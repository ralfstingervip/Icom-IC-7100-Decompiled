/* @@ 0xFFF268D9 sub_FFF268D9 | 125B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF268D9(void)
{
 char cVar1;
 bool bVar2;
 undefined1 uVar3;
 cVar1 = sub_FFF36ECD();
 uVar3 = 0;
 if (cVar1 == '\0') {
  bVar2 = sub_FFF3BE02((uint)DAT_0000c0d9);
  if (bVar2) {
   if (DAT_000005f9 == '\0') {
    if (DAT_000005e8 == '\x05') {
     uVar3 = 4;
     sub_FFF14A1F();
    }
    else if (((DAT_000005e8 == '\x02') || (DAT_000005e8 == '\x03')) || (DAT_000005e8 == '\x04'))
    {
     uVar3 = 2;
     sub_FFF14968();
    }
   }
   else {
    uVar3 = 3;
    sub_FFF145D5();
   }
  }
  else if (DAT_0000af79 == '\x01') {
   uVar3 = 5;
   sub_FFF3324E();
  }
  else if (DAT_0000af79 == '\x02') {
   uVar3 = 5;
   sub_FFF33682();
  }
 }
 else {
  uVar3 = 1;
  sub_FFF37575();
 }
 DAT_0000b43a = uVar3;
 return;
}

/* @@ 0xFFF26956 sub_FFF26956 | 262B | ghidra | callers(1): sub_FFF288CC | strings:  OUT;  END */
void sub_FFF26956(char param_1)
{
 bool bVar2;
 char cVar3;
 uint uVar1;
 char *pcVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF0C1B1();
 DAT_0000b1fa = 0x17;
 sub_FFF2E6B7(&DAT_0000b217,0xac);
 if (param_1 == '\x01') {
  DAT_0000b219 = !bVar2;
  if ((bool)DAT_0000b219) {
   DAT_0000b21a = DAT_00008ac7;
  }
 }
 else {
  if (param_1 == '\x02') {
   DAT_0000b219 = 4;
   cVar3 = sub_FFF2BE7B();
   pcVar4 = &DAT_fff9e846;
   if (cVar3 == '\0') {
    pcVar4 = " IN";
   }
  }
  else {
   if (param_1 != '\x03') {
    if (param_1 == '\x05') {
     DAT_0000b219 = 6;
     DAT_0000b21a = DAT_00008ac7 & 1;
    }
    else if (param_1 == '\x04') {
     DAT_0000b219 = 5;
     cVar3 = sub_FFF2BE7B();
     pcVar4 = &DAT_fff9e85c;
     if (cVar3 == '\0') {
      pcVar4 = " END";
     }
     sub_FFF1AB07((char *)&DAT_0000b1fb,pcVar4);
     DAT_0000b21a = 100;
    }
    goto LAB_fff26a2d;
   }
   if (bVar2) {
    DAT_0000b219 = 3;
   }
   else {
    DAT_0000b219 = 2;
   }
   cVar3 = sub_FFF2BE7B();
   pcVar4 = &DAT_fff9e850;
   if (cVar3 == '\0') {
    pcVar4 = " OUT";
   }
  }
  sub_FFF1AB07((char *)&DAT_0000b1fb,pcVar4);
  DAT_0000b21b = DAT_00008ac7;
 }
LAB_fff26a2d:
 if ((param_1 == '\x02') || (param_1 == '\x03')) {
  uVar5 = 0xfff26a38;
  uVar1 = sub_FFF0C20F();
  sub_FFF26BB9(&DAT_0000b21a,100,uVar1,0,CONCAT13(100,(int3)uVar5));
 }
 sub_FFF2501F(0,&DAT_0000b21c);
 return;
}

/* @@ 0xFFF26A5C sub_FFF26A5C | 19B | ghidra | callers(0):  */
void sub_FFF26A5C(void)
{
 DAT_00008ac7 = 1;
 DAT_0000da47._0_1_ = 0;
 return;
}

/* @@ 0xFFF26A6F sub_FFF26A6F | 330B | ghidra | callers(0):  */
void sub_FFF26A6F(void)
{
 char cVar1;
 if (((DAT_0000d3be & 0x80) != 0) ||
  (((DAT_0000d3be & 0x40) == 0 && ((DAT_0000d3c4 & 7) >> 1 == 0)))) {
  cVar1 = sub_FFF11D35();
  DAT_0000b2a2 = cVar1 != '\0';
  return;
 }
 DAT_0000b288 = 3;
 if ((DAT_0000d5a8 & 0x40) == 0) {
  sub_FFF26ABC();
  return;
 }
 sub_FFF26B2F();
 return;
}

/* @@ 0xFFF26AB8 sub_FFF26AB8 | 2B | ghidra | callers(0):  */
void sub_FFF26AB8(void)
{
 sub_FFF26A6F();
 return;
}

/* @@ 0xFFF26ABA sub_FFF26ABA | 2B | ghidra | callers(0):  */
void sub_FFF26ABA(void)
{
 sub_FFF26A6F();
 return;
}

/* @@ 0xFFF26ABC sub_FFF26ABC | 115B | ghidra | callers(0):  */
void sub_FFF26ABC(void)
{
 uint uVar1;
 byte bVar2;
 char cVar3;
 uint uVar4;
 DAT_0000b2a2 = 0;
 uVar4 = 0xfff26acb;
 uVar1 = sub_FFF3F6B0();
 sub_FFF2509E(&DAT_0000b2a3,uVar1,'\0','\0',uVar4 & 0xffffff);
 bVar2 = sub_FFF3F656(2);
 if (((&DAT_0000d3c4)[(uint)bVar2 * 0x24] & 0x80) == 0) {
  DAT_0000b2ab = DAT_0000b2ab & 3 |
         (&DAT_fff9b6c5)[(byte)(&DAT_0000d3c3)[(uint)bVar2 * 0x24] & 0xf] << 3;
 }
 else {
  DAT_0000b2ab = DAT_0000b2ab & 7 |
         (&DAT_fff9b6c5)[(byte)(&DAT_0000d3c3)[(uint)bVar2 * 0x24] & 0xf] << 3 | 4;
 }
 cVar3 = sub_FFF11D35();
 DAT_0000b2ac = cVar3 != '\0';
 return;
}

/* @@ 0xFFF26B2F sub_FFF26B2F | 138B | ghidra | callers(0):  */
void sub_FFF26B2F(void)
{
 uint uVar1;
 undefined1 *puVar2;
 char cVar3;
 int iVar4;
 uint uVar5;
 uint *puVar6;
 undefined1 uVar7;
 undefined1 uVar8;
 undefined1 auStack_14 [8];
 uVar1 = sub_FFF3F6B0();
 uVar7 = 0x2b;
 uVar5 = uVar1 - DAT_0000d3bf;
 if (uVar1 < DAT_0000d3bf) {
  uVar5 = -uVar5;
  uVar7 = 0x2d;
 }
 uVar8 = 0x58;
 sub_FFF1AA0A((int)auStack_14,uVar5,5);
 for (puVar6 = &DAT_fff8466c; uVar5 < *puVar6; puVar6 = puVar6 + 2) {
 }
 DAT_0000b2a2 = 1;
 puVar2 = &DAT_0000b2a3;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 DAT_0000b2a3 = uVar7;
 sub_FFF25044(auStack_14 + *(byte *)(puVar6 + 1),&DAT_0000b2a4,*(undefined1 *)((int)puVar6 + 5),
       *(char *)((int)puVar6 + 6),
       CONCAT13('\x04' - *(char *)((int)puVar6 + 6),CONCAT12(1,CONCAT11(2,uVar8))));
 DAT_0000b2a6._3_1_ = *(undefined1 *)((int)puVar6 + 7);
 cVar3 = sub_FFF11D35();
 DAT_0000b2ac = cVar3 != '\0';
 return;
}

/* @@ 0xFFF26BB9 sub_FFF26BB9 | 25B | ghidra | callers(6): sub_FFF26956, sub_FFF26C04, sub_FFF26FF4, sub_FFF31FF9, sub_FFF3207C */
void sub_FFF26BB9(undefined1 *param_1,uint param_2,int param_3,int param_4,uint param_5)
{
 uint uVar1;
 uint uVar2;
 uVar2 = (param_3 - param_4 & 0xffU) * (param_2 & 0xff);
 uVar1 = (param_5 >> 0x18) - param_4 & 0xff;
 if (uVar1 != 0 && (uVar1 != 0x80000000 || uVar2 != 0xffffffff)) {
  uVar2 = uVar2 / uVar1;
 }
 *param_1 = (char)uVar2;
 return;
}

/* @@ 0xFFF26BD2 sub_FFF26BD2 | 50B | ghidra | callers(3): sub_FFF26C59, sub_FFF31FF9, sub_FFF33C9F */
void sub_FFF26BD2(int param_1,uint param_2)
{
 undefined2 uVar1;
 undefined1 auStack_8 [4];
 uVar1 = 0x6bea;
 sub_FFF1A9E2(auStack_8,((param_2 & 0xff) * 100) / 0xff);
 sub_FFF2507E(auStack_8,param_1,0,'\x03',CONCAT22(0x106,uVar1));
 *(undefined1 *)(param_1 + 3) = 0x25;
 return;
}

/* @@ 0xFFF26C04 sub_FFF26C04 | 35B | ghidra | callers(6): sub_FFF26C59, sub_FFF26C7D, sub_FFF26C8B, sub_FFF26CE8, sub_FFF26D29 */
void sub_FFF26C04(undefined4 *param_1)
{
 undefined3 in_stack_fffffffd;
 DAT_0000b2b6 = 1;
 sub_FFF26BB9(&DAT_0000b2b7,0x3c,(uint)*(byte *)*param_1,(uint)*(byte *)(param_1 + 3),
       CONCAT13(*(undefined1 *)(param_1 + 4),in_stack_fffffffd));
 return;
}

/* @@ 0xFFF26C27 sub_FFF26C27 | 1B | ghidra | callers(0):  */
void sub_FFF26C27(void)
{
 return;
}

/* @@ 0xFFF26C28 sub_FFF26C28 | 49B | ghidra | callers(1): sub_FFF26C7D */
void sub_FFF26C28(undefined4 *param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined2 uVar4;
 undefined1 local_4 [4];
 uVar4 = 0x6c32;
 uVar1 = sub_FFF1A9C9((uint)*(byte *)*param_1);
 local_4[0] = (undefined1)uVar1;
 puVar2 = &DAT_0000b2b8;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 sub_FFF2507E(local_4,&DAT_0000b2b8,1,'\x02',CONCAT22(0x106,uVar4));
 return;
}

/* @@ 0xFFF26C59 sub_FFF26C59 | 36B | ghidra | callers(0):  */
void sub_FFF26C59(undefined4 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b2b8;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF26BD2(0xb2b8,(uint)*(byte *)*param_1);
 sub_FFF26C04(param_1);
 return;
}

/* @@ 0xFFF26C7D sub_FFF26C7D | 14B | ghidra | callers(0):  */
void sub_FFF26C7D(undefined4 *param_1)
{
 sub_FFF26C28(param_1);
 sub_FFF26C04(param_1);
 return;
}

/* @@ 0xFFF26C8B sub_FFF26C8B | 93B | ghidra | callers(0):  */
void sub_FFF26C8B(undefined4 *param_1)
{
 char cVar1;
 uint uVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 undefined1 uVar7;
 undefined1 local_c [4];
 uVar7 = 0x9f;
 uVar2 = sub_FFF1A9C9((uint)*(byte *)*param_1);
 local_c[0] = (undefined1)uVar2;
 puVar3 = &DAT_0000b2b8;
 for (iVar6 = 10; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 sub_FFF25044(local_c,&DAT_0000b2b8,1,'\x01',CONCAT22(0x101,CONCAT11(6,uVar7)));
 pcVar4 = "sec";
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 puVar3 = &DAT_0000b2bb;
 puVar5 = &DAT_fff9e863;
 for (iVar6 = -2 - iVar6; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = *puVar5;
  puVar3 = puVar3 + 1;
  puVar5 = puVar5 + 1;
 }
 sub_FFF26C04(param_1);
 return;
}

/* @@ 0xFFF26CE8 sub_FFF26CE8 | 65B | ghidra | callers(0):  */
void sub_FFF26CE8(undefined4 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 undefined1 uVar3;
 undefined1 auStack_c [4];
 uVar3 = 0xfe;
 sub_FFF1A9E2(auStack_c,(uint)*(byte *)*param_1);
 puVar1 = &DAT_0000b2b8;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF25044(auStack_c,&DAT_0000b2b8,0,'\x02',CONCAT22(0x101,CONCAT11(6,uVar3)));
 DAT_0000b2bc = 100;
 sub_FFF26C04(param_1);
 return;
}

/* @@ 0xFFF26D29 sub_FFF26D29 | 65B | ghidra | callers(0):  */
void sub_FFF26D29(undefined4 *param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined2 uVar4;
 undefined1 local_8 [4];
 uVar4 = 0x6d3b;
 uVar1 = sub_FFF1A9C9((uint)(byte)(*(char *)*param_1 + 1));
 local_8[0] = (undefined1)uVar1;
 puVar2 = &DAT_0000b2b8;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 sub_FFF2507E(local_8,&DAT_0000b2b8,1,'\x02',CONCAT22(0x106,uVar4));
 sub_FFF26C04(param_1);
 return;
}

/* @@ 0xFFF26D6A sub_FFF26D6A | 73B | ghidra | callers(0):  */
void sub_FFF26D6A(undefined4 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 undefined2 uVar3;
 undefined1 auStack_8 [4];
 uVar3 = 0x6d86;
 sub_FFF1A9E2(auStack_8,((uint)*(byte *)*param_1 * 99) / 0xff + 1 & 0xff);
 puVar1 = &DAT_0000b2b8;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF2507E(auStack_8,&DAT_0000b2b8,0,'\x03',CONCAT22(0x106,uVar3));
 sub_FFF26C04(param_1);
 return;
}

/* @@ 0xFFF26DB3 sub_FFF26DB3 | 46B | ghidra | callers(0):  */
void sub_FFF26DB3(undefined4 *param_1,int param_2)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 *puVar4;
 puVar4 = (undefined1 *)
     (*(int *)(param_2 + 4) + (uint)*(byte *)(param_2 + 1) * (uint)*(byte *)*param_1);
 puVar2 = &DAT_0000b2b8;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b2b8;
 uVar1 = (uint)*(byte *)(param_2 + 1);
 for (iVar3 = (uint)(10 < uVar1) * 10 + (10 >= uVar1) * uVar1; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 return;
}

/* @@ 0xFFF26DE1 sub_FFF26DE1 | 103B | ghidra | callers(5): sub_FFF26E48, sub_FFF26E4A, sub_FFF26E4C, sub_FFF26E4E, sub_FFF26E50 */
void sub_FFF26DE1(void)
{
 uint uVar1;
 undefined *puVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 char *pcVar6;
 uVar1 = (uint)DAT_0000d928;
 puVar3 = &DAT_0000b2a2;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 iVar4 = 0x14;
 puVar2 = (&PTR_aCompLevel_fff87298)[uVar1 * 8];
 iVar5 = 0;
 pcVar6 = &DAT_0000b2a2;
 do {
  if (puVar2[iVar5] == '\0') break;
  *pcVar6 = puVar2[iVar5];
  iVar5 = iVar5 + 1;
  iVar4 = iVar4 + -1;
  pcVar6 = pcVar6 + 1;
 } while (iVar4 != 0);
 if ((code *)(&PTR_sub_FFF26C27_fff8469c)[(uint)(byte)(&DAT_fff8729c)[uVar1 * 0x20] * 2] ==
   sub_FFF26DB3) {
  sub_FFF26DB3(&PTR_DAT_fff87280 + uVar1 * 8,
        *(int *)(&DAT_fff846a0 + (uint)(byte)(&DAT_fff8729c)[uVar1 * 0x20] * 8));
  return;
 }
 (*(code *)(&PTR_sub_FFF26C27_fff8469c)[(uint)(byte)(&DAT_fff8729c)[uVar1 * 0x20] * 2])
      (&PTR_DAT_fff87280 + uVar1 * 8);
 return;
}

/* @@ 0xFFF26E48 sub_FFF26E48 | 2B | ghidra | callers(0):  */
void sub_FFF26E48(void)
{
 sub_FFF26DE1();
 return;
}

/* @@ 0xFFF26E4A sub_FFF26E4A | 2B | ghidra | callers(0):  */
void sub_FFF26E4A(void)
{
 sub_FFF26DE1();
 return;
}

/* @@ 0xFFF26E4C sub_FFF26E4C | 2B | ghidra | callers(0):  */
void sub_FFF26E4C(void)
{
 sub_FFF26DE1();
 return;
}

/* @@ 0xFFF26E4E sub_FFF26E4E | 2B | ghidra | callers(0):  */
void sub_FFF26E4E(void)
{
 sub_FFF26DE1();
 return;
}

/* @@ 0xFFF26E50 sub_FFF26E50 | 2B | ghidra | callers(0):  */
void sub_FFF26E50(void)
{
 sub_FFF26DE1();
 return;
}

/* @@ 0xFFF26E52 sub_FFF26E52 | 1B | ghidra | callers(0):  */
void sub_FFF26E52(void)
{
 return;
}

/* @@ 0xFFF26E53 sub_FFF26E53 | 206B | ghidra | callers(0):  */
void sub_FFF26E53(void)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 undefined1 *puVar6;
 undefined1 *puVar7;
 int iVar8;
 DAT_0000b302 = 0;
 DAT_0000b397._1_1_ = DAT_0000c3f9;
 DAT_0000b397._3_1_ = 0;
 DAT_0000b397._2_1_ = 0;
 if ((DAT_0000a85e & 0x80) != 0) {
  if ((DAT_0000a85e & 0x20) != 0) {
   DAT_0000b397._2_1_ = DAT_0000a85b;
  }
  if ((DAT_0000a85e & 0x40) == 0) {
   uVar1 = 0;
   if ((DAT_0000aef9 & 0x80) == 0) goto LAB_fff26e9b;
  }
  else {
   uVar1 = 1;
  }
  DAT_0000b302 = uVar1;
  DAT_0000b397._3_1_ = DAT_0000a85b;
 }
LAB_fff26e9b:
 iVar8 = 4;
 puVar6 = &DAT_0000be1b;
 puVar7 = &DAT_0000b303;
 do {
  if (DAT_0000c332 == '\0') {
   puVar2 = puVar7;
   for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
  }
  else {
   puVar2 = puVar7;
   puVar3 = puVar6;
   for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
  }
  puVar7 = puVar7 + 0x13;
  puVar6 = puVar6 + 0x46;
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 if (((DAT_0000a85e & 0x80) != 0) && ((DAT_0000a85e & 0x40) != 0)) {
  puVar6 = &DAT_0000b34f;
  puVar7 = (undefined1 *)(DAT_00000654 + -1);
  for (uVar5 = ((uint)DAT_0000a85d - (uint)DAT_0000a85c) + 1 & 0xff; uVar5 != 0; uVar5 = uVar5 - 1
    ) {
   *puVar6 = *puVar7;
   puVar6 = puVar6 + 1;
   puVar7 = puVar7 + 1;
  }
 }
 if (DAT_0000a859 == '\0') {
  return;
 }
 sub_FFF26F21(&DAT_0000b39b);
 return;
}

/* @@ 0xFFF26F21 sub_FFF26F21 | 44B | ghidra | callers(3): sub_FFF26E53, sub_FFF2E6C3, sub_FFF32966 */
void sub_FFF26F21(undefined1 *param_1)
{
 undefined1 uVar1;
 undefined1 auStack_8 [4];
 uVar1 = 0x35;
 sub_FFF1A9E2(auStack_8,(uint)DAT_00002cce);
 sub_FFF25044(auStack_8,param_1,1,'\x02',CONCAT22(0x200,CONCAT11(2,uVar1)));
 return;
}

/* @@ 0xFFF26F4D sub_FFF26F4D | 167B | ghidra | callers(1): sub_FFF26FF4 */
void sub_FFF26F4D(void)
{
 undefined1 *puVar1;
 char cVar2;
 char cVar3;
 undefined1 *puVar4;
 int iVar5;
 undefined1 *puVar6;
 int iVar7;
 int iVar8;
 if (DAT_0000c331 != '\0') {
  iVar8 = 4;
  iVar7 = 0;
  puVar6 = &DAT_0000b2a2;
  do {
   if ((&DAT_000017a8)[iVar7] == '\x01') {
    puVar4 = &DAT_000017a9 + iVar7;
    puVar1 = puVar6;
    for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar1 = *puVar4;
     puVar1 = puVar1 + 1;
     puVar4 = puVar4 + 1;
    }
   }
   puVar6 = puVar6 + 0x10;
   iVar7 = iVar7 + 0x18;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
 }
 if (((DAT_0000c0d9 != 0xf) || (DAT_00011c46 != '\x03')) && (cVar2 = sub_FFF68850(), cVar2 != '\0')
  ) {
  DAT_0000b2e3 = DAT_00011c46 + '\x01';
  cVar3 = sub_FFF6881E();
  if (cVar3 != '\0') {
   DAT_0000b2e2 = DAT_00011c46 + '\x01';
   if ((cVar2 == '\x02') && ((DAT_0000aef9 & 0x80) == 0)) {
    DAT_0000b2e3 = 0;
    return;
   }
  }
 }
 return;
}

/* @@ 0xFFF26FF4 sub_FFF26FF4 | 94B | ghidra | callers(0):  */
void sub_FFF26FF4(void)
{
 undefined3 in_stack_fffffff9;
 undefined2 uVar1;
 undefined1 auStack_4 [4];
 DAT_0000b2e4._0_1_ = 1;
 sub_FFF26BB9((undefined1 *)((int)&DAT_0000b2e4 + 1),0x23,(uint)DAT_0000c110,0,
       CONCAT13(0xff,in_stack_fffffff9));
 uVar1 = 0x7035;
 sub_FFF1A9E2(auStack_4,((uint)DAT_0000c110 * 100) / 0xff);
 sub_FFF2507E(auStack_4,&DAT_0000b2e6,0,'\x03',CONCAT22(0x102,uVar1));
 sub_FFF26F4D();
 return;
}

/* @@ 0xFFF27052 sub_FFF27052 | 485B | ghidra | callers(1): sub_FFF2739A | strings: 1A1B2A2B3A3BC1C2C1C2CALL1CALL2CALL1CALL2; LSB   LSB-D USB   USB-D CW    CW    CW-R; ---	---	--; ------ */
void sub_FFF27052(void)
{
 byte bVar1;
 byte bVar5;
 uint uVar2;
 uint uVar3;
 bool bVar6;
 undefined1 *puVar4;
 undefined *puVar7;
 undefined2 *puVar8;
 int iVar9;
 uint uVar10;
 uint uVar11;
 uint uVar12;
 undefined *puVar13;
 undefined2 uVar15;
 undefined4 uVar14;
 undefined1 local_24 [4];
 undefined1 local_20 [4];
 bVar5 = DAT_00000859;
 uVar11 = DAT_00000854;
 if (DAT_0000c0d9 == 0x24) {
  uVar2 = (uint)DAT_0000086a;
  uVar10 = (uint)DAT_0000086b;
  uVar12 = (uint)DAT_00000858;
  puVar13 = &DAT_0000085a;
  if ((DAT_0000a81b & 0x80) == 0) goto LAB_fff271b6;
  if (uVar2 < 100) {
   DAT_0000b2a6._1_1_ = 0;
   _DAT_0000b2a3 = CONCAT11(DAT_0000086b + 0x41,0x2d);
   uVar15 = 0x70aa;
   uVar3 = sub_FFF1A9C9(uVar2);
   puVar4 = local_24;
   local_24[0] = (undefined1)uVar3;
   goto LAB_fff2716b;
  }
  puVar8 = (undefined2 *)(&DAT_fff9b69d + (uVar2 - 100) * 2);
  if (uVar2 < 0x6a) goto LAB_fff271a5;
  if (uVar2 < 0x6c) {
   DAT_0000b2a6._1_1_ = 1;
  }
  else {
   DAT_0000b2a6._1_1_ = 2;
  }
  _DAT_0000b2a3 = 0x202d;
 }
 else {
  bVar5 = sub_FFF2B194();
  bVar1 = DAT_0000d40a;
  uVar2 = (uint)(char)bVar5;
  uVar10 = (uint)DAT_0000d40a;
  sub_FFF2B0F0(bVar5);
  uVar11 = DAT_0000d54e;
  bVar5 = (DAT_0000d553 & 0x80) != 0;
  uVar12 = DAT_0000d552 & 0xf;
  puVar13 = &DAT_0000d596;
  if ((int)uVar2 < 100) {
   DAT_0000b2a6._1_1_ = 0;
   bVar6 = sub_FFF2AF85((uint)DAT_0000d409);
   if (bVar6) {
    DAT_0000b2a2 = DAT_0000b2a2 | 0x80;
   }
   else {
    DAT_0000b2a2 = DAT_0000b2a2 & 0x7f;
   }
   _DAT_0000b2a3 = CONCAT11(bVar1 + 0x41,0x2d);
   uVar15 = 0x715b;
   uVar3 = sub_FFF1A9C9(uVar2);
   local_20[0] = (undefined1)uVar3;
   puVar4 = local_20;
LAB_fff2716b:
   sub_FFF2507E(puVar4,&DAT_0000b2a5,1,'\x02',CONCAT22(6,uVar15));
   goto LAB_fff271b6;
  }
  puVar8 = (undefined2 *)(&DAT_fff9b69d + (uVar2 - 100) * 2);
  if ((int)uVar2 < 0x6a) {
LAB_fff271a5:
   DAT_0000b2a6._1_1_ = 0;
  }
  else {
   if ((int)uVar2 < 0x6c) {
    DAT_0000b2a6._1_1_ = 1;
   }
   else {
    DAT_0000b2a6._1_1_ = 2;
   }
   _DAT_0000b2a3 = 0x202d;
  }
 }
 _DAT_0000b2a5 = *puVar8;
LAB_fff271b6:
 uVar14 = 0xfff271be;
 bVar6 = sub_FFF2AF36(uVar10,uVar2);
 if (bVar6) {
  sub_FFF1AB07((char *)((int)&DAT_0000b2a6 + 2),"---\t---\t--");
  sub_FFF1AB07(&DAT_0000b2b2,"------");
  return;
 }
 sub_FFF2509E((undefined1 *)((int)&DAT_0000b2a6 + 2),uVar11,'\0','\x01',CONCAT13(1,(int3)uVar14));
 sub_FFF28053((char *)((int)&DAT_0000b2a6 + 2),'\n','.','\t');
 puVar4 = &DAT_0000b2b2;
 puVar7 = &aLsbLsbDUsbUsbD + (uint)bVar5 * 6 + uVar12 * 0xc;
 for (iVar9 = 6; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar4 = *puVar7;
  puVar4 = puVar4 + 1;
  puVar7 = puVar7 + 1;
 }
 puVar4 = &DAT_0000b2b8;
 for (iVar9 = 0x10; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar4 = *puVar13;
  puVar4 = puVar4 + 1;
  puVar13 = puVar13 + 1;
 }
 return;
}

/* @@ 0xFFF27237 sub_FFF27237 | 355B | ghidra | callers(1): sub_FFF2E6C3 | strings: 1A1B2A2B3A3BC1C2C1C2CALL1CALL2CALL1CALL2; LSB   LSB-D USB   USB-D CW    CW    CW-R; SPLIT; DUP- ; DUP+ ;      ; ---.---.--; ------ */
void sub_FFF27237(byte param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 byte bVar4;
 byte bVar5;
 uint uVar6;
 undefined4 *puVar7;
 bool bVar9;
 undefined1 *puVar8;
 undefined *puVar10;
 char *pcVar11;
 undefined1 *puVar12;
 int iVar13;
 int iVar14;
 uint uVar15;
 undefined2 uVar17;
 undefined4 uVar16;
 undefined1 local_20 [4];
 bVar5 = DAT_0000d40a;
 uVar15 = param_2 & 0xff;
 iVar14 = uVar15 * 0x4e;
 uVar1 = (uint)param_1;
 uVar2 = (uint)DAT_0000d40a;
 sub_FFF2B0F0(param_1);
 uVar6 = DAT_0000d54e;
 uVar3 = (uint)DAT_0000d552;
 bVar4 = DAT_0000d553 & 0x80;
 puVar7 = &DAT_0000b1fb;
 for (iVar13 = 0x14; iVar13 != 0; iVar13 = iVar13 + -1) {
  *(undefined1 *)puVar7 = 0x20;
  puVar7 = (undefined4 *)((int)puVar7 + 1);
 }
 DAT_0000b201 = bVar5 + 0x41;
 DAT_0000b1fb._1_1_ = 0x42;
 DAT_0000b1fb._2_2_ = 0x414e;
 DAT_0000b1ff = 0x4b2d;
 *(undefined1 *)(&DAT_0000b304 + uVar15 * 0x27) = 0;
 if (uVar1 < 100) {
  uVar17 = 0x72ac;
  uVar15 = sub_FFF1A9C9(uVar1);
  local_20[0] = (undefined1)uVar15;
  sub_FFF2507E(local_20,&DAT_0000b302 + iVar14,1,'\x02',CONCAT22(6,uVar17));
 }
 else {
  if (uVar1 < 0x6c) {
   if (0x69 < uVar1) {
    *(undefined1 *)(&DAT_0000b304 + uVar15 * 0x27) = 1;
   }
  }
  else {
   *(undefined1 *)(&DAT_0000b304 + uVar15 * 0x27) = 2;
  }
  *(undefined2 *)(&DAT_0000b302 + iVar14) = *(undefined2 *)(&DAT_fff9b69d + (uVar1 - 100) * 2);
 }
 bVar9 = sub_FFF2AF85(uVar1);
 *(bool *)(iVar14 + 0xb305) = bVar9;
 uVar16 = 0xfff272fa;
 bVar9 = sub_FFF2AF36(uVar2,uVar1);
 if (bVar9) {
  sub_FFF1AB07(&DAT_0000b306 + iVar14,"---.---.--");
  sub_FFF1AB07(&DAT_0000b310 + iVar14,"------");
  return;
 }
 sub_FFF2509E(&DAT_0000b306 + iVar14,uVar6,'\0','\x01',CONCAT13(1,(int3)uVar16));
 puVar8 = &DAT_0000b310 + iVar14;
 puVar10 = &aLsbLsbDUsbUsbD + (uint)(bVar4 != 0) * 6 + (uVar3 & 0xf) * 0xc;
 for (iVar13 = 6; iVar13 != 0; iVar13 = iVar13 + -1) {
  *puVar8 = *puVar10;
  puVar8 = puVar8 + 1;
  puVar10 = puVar10 + 1;
 }
 if ((DAT_0000d54d & 0x40) == 0) {
  uVar15 = (DAT_0000d553 & 7) >> 1;
  if (uVar15 == 1) {
   pcVar11 = "DUP- ";
  }
  else if (uVar15 == 2) {
   pcVar11 = "DUP+ ";
  }
  else {
   pcVar11 = "     ";
  }
 }
 else {
  pcVar11 = "SPLIT";
 }
 sub_FFF1AB07(&DAT_0000b316 + iVar14,pcVar11);
 puVar8 = &DAT_0000b31b + iVar14;
 puVar12 = &DAT_0000d596;
 for (iVar13 = 0x10; iVar13 != 0; iVar13 = iVar13 + -1) {
  *puVar8 = *puVar12;
  puVar8 = puVar8 + 1;
  puVar12 = puVar12 + 1;
 }
 return;
}

/* @@ 0xFFF2739A sub_FFF2739A | 3B | ghidra | callers(0):  */
void sub_FFF2739A(void)
{
 sub_FFF27052();
 return;
}

/* @@ 0xFFF2739D sub_FFF2739D | 371B | ghidra | callers(0):  */
void sub_FFF2739D(void)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 int iVar4;
 char *pcVar5;
 byte *pbVar6;
 uint uVar7;
 uint uVar8;
 bool bVar9;
 byte abStack_18 [4];
 bVar9 = (DAT_0000c0dd & 0x80) != 0;
 puVar1 = &DAT_0000b2ac;
 for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b2e6;
 for (iVar4 = 0x1c; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if (bVar9) {
  puVar1 = &DAT_0000b2e6;
  DAT_0000b28d = 2;
  puVar3 = &DAT_0000d18e;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar1 = &DAT_0000b2ed;
  puVar3 = &DAT_0000d1d4;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar1 = &DAT_0000b2f4;
  puVar3 = &DAT_0000d21a;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar1 = &DAT_0000b2fb;
  puVar3 = &DAT_0000d260;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 if ((DAT_00008cda & 0x40) == 0) {
  DAT_0000b2a2 = DAT_0000b2a2 & 0x7f;
 }
 else {
  DAT_0000b2a2 = DAT_0000b2a2 | 0x80;
 }
 if (((DAT_0000aef9 & 0x80) == 0) || (DAT_00008ce1 == '\0')) {
  DAT_0000b2a2 = DAT_0000b2a2 & 0xbf;
 }
 else {
  DAT_0000b2a2 = DAT_0000b2a2 | 0x40;
 }
 uVar8 = 0x12;
 uVar2 = 0xd;
 if (bVar9) {
  uVar8 = 9;
  uVar2 = 0x1a;
 }
 iVar4 = 0x35;
 pbVar6 = &DAT_0000aa4f;
 pcVar5 = (char *)((int)&DAT_0000b2ad + 2);
 do {
  uVar7 = (uint)*pbVar6;
  pbVar6 = pbVar6 + 1;
  if (uVar8 != 0) {
   uVar7 = uVar7 / uVar8;
  }
  *pcVar5 = (uVar2 < uVar7) * (char)uVar2 + (uVar2 >= uVar7) * (char)uVar7;
  iVar4 = iVar4 + -1;
  pcVar5 = pcVar5 + 1;
 } while (iVar4 != 0);
 DAT_0000b2e4 = 0x1422;
 if (DAT_0000b18c != '\0') {
  pbVar6 = abStack_18;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pbVar6 = 0;
   pbVar6 = pbVar6 + 1;
  }
  if (DAT_0000b18d == '\x01') {
   abStack_18[0] = abStack_18[0] | 0x10;
  }
  else if (DAT_0000b18d == '\x02') {
   abStack_18[0] = abStack_18[0] | 0x20;
  }
  else if (DAT_0000b18d == '\x03') {
   abStack_18[0] = abStack_18[0] | 0x40;
  }
  else if (DAT_0000b18d == '\x04') {
   abStack_18[0] = abStack_18[0] | 0x80;
  }
  if (DAT_0000b18e == '\x01') {
   abStack_18[0] = abStack_18[0] | 8;
  }
  else if (DAT_0000b18e == '\x02') {
   abStack_18[0] = abStack_18[0] | 4;
  }
  else if (DAT_0000b18e == '\x03') {
   abStack_18[0] = abStack_18[0] | 2;
  }
  else if (DAT_0000b18e == '\x04') {
   abStack_18[0] = abStack_18[0] | 1;
  }
  DAT_0000b2ad._1_1_ = abStack_18[0];
 }
 sub_FFF27510();
 return;
}

/* @@ 0xFFF273A0 sub_FFF273A0 | 368B | ghidra | callers(0):  */
void sub_FFF273A0(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 char *pcVar5;
 byte *pbVar6;
 uint uVar7;
 bool bVar8;
 undefined2 uVar9;
 undefined1 local_1c [4];
 byte local_18 [4];
 bVar8 = (DAT_0000c0dd & 0x80) != 0;
 puVar2 = &DAT_0000b2ac;
 for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b2e6;
 for (iVar4 = 0x1c; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 if (bVar8) {
  puVar2 = &DAT_0000b2e6;
  DAT_0000b28d = 2;
  puVar3 = &DAT_0000d18e;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b2ed;
  puVar3 = &DAT_0000d1d4;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b2f4;
  puVar3 = &DAT_0000d21a;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b2fb;
  puVar3 = &DAT_0000d260;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 if ((DAT_00008cda & 0x40) == 0) {
  DAT_0000b2a2 = DAT_0000b2a2 & 0x7f;
 }
 else {
  DAT_0000b2a2 = DAT_0000b2a2 | 0x80;
 }
 if (((DAT_0000aef9 & 0x80) == 0) || (DAT_00008ce1 == '\0')) {
  DAT_0000b2a2 = DAT_0000b2a2 & 0xbf;
 }
 else {
  DAT_0000b2a2 = DAT_0000b2a2 | 0x40;
 }
 DAT_0000b2a2 = DAT_0000b2a2 | 0x20;
 DAT_0000b2ab = (undefined1)(((uint)DAT_0000c10e * 0x23) / 0xf);
 uVar9 = 0x7454;
 uVar7 = sub_FFF1A9C9((uint)DAT_0000c10e);
 local_1c[0] = (undefined1)uVar7;
 sub_FFF2507E(local_1c,&DAT_0000b2ac,1,'\x02',CONCAT22(0x106,uVar9));
 if (bVar8) {
  iVar4 = 0x35;
  pbVar6 = &DAT_0000aa4f;
  pcVar5 = (char *)((int)&DAT_0000b2ad + 2);
  do {
   bVar1 = *pbVar6;
   pbVar6 = pbVar6 + 1;
   uVar7 = bVar1 / 9;
   *pcVar5 = (0x1a < uVar7) * '\x1a' + (0x1a >= uVar7) * (char)uVar7;
   iVar4 = iVar4 + -1;
   pcVar5 = pcVar5 + 1;
  } while (iVar4 != 0);
  DAT_0000b2e4 = 0x1422;
 }
 if (DAT_0000b18c != '\0') {
  pbVar6 = local_18;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pbVar6 = 0;
   pbVar6 = pbVar6 + 1;
  }
  if (DAT_0000b18d == '\x01') {
   local_18[0] = local_18[0] | 0x10;
  }
  else if (DAT_0000b18d == '\x02') {
   local_18[0] = local_18[0] | 0x20;
  }
  else if (DAT_0000b18d == '\x03') {
   local_18[0] = local_18[0] | 0x40;
  }
  else if (DAT_0000b18d == '\x04') {
   local_18[0] = local_18[0] | 0x80;
  }
  if (DAT_0000b18e == '\x01') {
   local_18[0] = local_18[0] | 8;
  }
  else if (DAT_0000b18e == '\x02') {
   local_18[0] = local_18[0] | 4;
  }
  else if (DAT_0000b18e == '\x03') {
   local_18[0] = local_18[0] | 2;
  }
  else if (DAT_0000b18e == '\x04') {
   local_18[0] = local_18[0] | 1;
  }
  DAT_0000b2ad._1_1_ = local_18[0];
 }
 sub_FFF27510();
 return;
}

/* @@ 0xFFF27510 sub_FFF27510 | 98B | ghidra | callers(1): sub_FFF2739D */
void sub_FFF27510(void)
{
 byte bVar1;
 undefined1 *puVar2;
 uint uVar3;
 int iVar4;
 undefined1 *puVar5;
 int iVar6;
 char *pcVar7;
 bVar1 = DAT_0000c0dd & 0x80;
 puVar2 = &DAT_0000b302;
 for (iVar6 = 0xb0; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 uVar3 = sub_FFF0E98A();
 iVar6 = 2;
 if (bVar1 != 0) {
  iVar6 = 8;
 }
 pcVar7 = &DAT_0000b2a3;
 for (iVar4 = 0; iVar4 < iVar6; iVar4 = iVar4 + 1) {
  *pcVar7 = (char)(iVar4 + uVar3) + (char)((int)(iVar4 + uVar3) / 8) * -8;
  pcVar7 = pcVar7 + 1;
 }
 puVar2 = &DAT_0000b302;
 puVar5 = &DAT_00008c29;
 for (iVar6 = 0xb0; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = *puVar5;
  puVar2 = puVar2 + 1;
  puVar5 = puVar5 + 1;
 }
 return;
}

/* @@ 0xFFF27572 sub_FFF27572 | 301B | ghidra | callers(0):  | strings: RT1:; RT2:; RT3:; RT4:; RT5:; RT6:; RT7:; RT8: */
void sub_FFF27572(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 bVar1 = DAT_0000c0dd & 0x80;
 iVar6 = 4;
 iVar5 = 0;
 do {
  puVar2 = &DAT_0000b302 + iVar5;
  for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_0000b306 + iVar5;
  for (iVar4 = 0x46; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  iVar5 = iVar5 + 0x4a;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 if (bVar1 != 0) {
  DAT_0000b28d = 2;
 }
 if ((DAT_0000c10f & 0x40) == 0) {
  sub_FFF1AB07(&DAT_0000b302,"RT1:");
  sub_FFF1AB07((char *)((int)&DAT_0000b349 + 3),"RT2:");
  sub_FFF1AB07(&DAT_0000b396,"RT3:");
  sub_FFF1AB07(&DAT_0000b3e0,"RT4:");
  puVar2 = &DAT_0000b306;
  puVar3 = &DAT_0000d18e;
  for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b350;
  puVar3 = &DAT_0000d1d4;
  for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = (undefined1 *)((int)&DAT_0000b397 + 3);
  puVar3 = &DAT_0000d21a;
  for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b3e4;
  puVar3 = &DAT_0000d260;
  for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  return;
 }
 sub_FFF1AB07(&DAT_0000b302,"RT5:");
 sub_FFF1AB07((char *)((int)&DAT_0000b349 + 3),"RT6:");
 sub_FFF1AB07(&DAT_0000b396,"RT7:");
 sub_FFF1AB07(&DAT_0000b3e0,"RT8:");
 puVar2 = &DAT_0000b306;
 puVar3 = &DAT_0000d2a6;
 for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar2 = &DAT_0000b350;
 puVar3 = &DAT_0000d2ec;
 for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar2 = (undefined1 *)((int)&DAT_0000b397 + 3);
 puVar3 = &DAT_0000d332;
 for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar2 = &DAT_0000b3e4;
 puVar3 = &DAT_0000d378;
 for (iVar5 = 0x46; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF2769F sub_FFF2769F | 37B | ghidra | callers(0):  */
void sub_FFF2769F(void)
{
 DAT_0000b2a2 = sub_FFF0E4BE((byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf);
 return;
}

/* @@ 0xFFF276C4 sub_FFF276C4 | 39B | ghidra | callers(0):  */
void sub_FFF276C4(void)
{
 byte bVar1;
 bVar1 = sub_FFF1D6DD();
 DAT_0000b2a2 = DAT_0000d920;
 DAT_0000b2a3 = *(undefined1 *)((int)&PTR_DAT_fff9ba6b + (uint)(byte)(&DAT_0000c177)[bVar1]);
 return;
}

/* @@ 0xFFF276EB sub_FFF276EB | 173B | ghidra | callers(0):  */
void sub_FFF276EB(void)
{
 undefined1 *puVar1;
 int iVar2;
 uint uVar3;
 byte local_8;
 puVar1 = &DAT_0000b219;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000b217 = DAT_0000b217 & 3;
 uVar3 = 0xfff27712;
 sub_FFF25502();
 if ((local_8 & 1) == 0) {
  DAT_0000b218 = DAT_0000b218 & 0xef;
 }
 else {
  DAT_0000b218 = DAT_0000b218 | 0x10;
 }
 if ((local_8 & 2) == 0) {
  DAT_0000b218 = DAT_0000b218 & 0xdf;
 }
 else {
  DAT_0000b218 = DAT_0000b218 | 0x20;
 }
 if ((local_8 & 4) == 0) {
  DAT_0000b218 = DAT_0000b218 & 0xbf;
 }
 else {
  DAT_0000b218 = DAT_0000b218 | 0x40;
 }
 if ((local_8 & 8) == 0) {
  DAT_0000b218 = DAT_0000b218 & 0x7f;
 }
 else {
  DAT_0000b218 = DAT_0000b218 | 0x80;
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF2509E(&DAT_0000b219,DAT_0000084c,(DAT_0000c0cf & 0x40) != 0,'\0',uVar3 & 0xffffff);
  if (((&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 0x80) != 0) {
   DAT_0000b217 = DAT_0000b217 & 7 |
          (&DAT_fff9b6c5)[(byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf] << 3 |
          4;
   return;
  }
  DAT_0000b217 = DAT_0000b217 & 3 |
         (&DAT_fff9b6c5)[(byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf] << 3;
 }
 return;
}

/* @@ 0xFFF27798 sub_FFF27798 | 203B | ghidra | callers(0):  */
void sub_FFF27798(void)
{
 byte *pbVar1;
 undefined1 *puVar2;
 char *pcVar3;
 undefined1 *puVar4;
 int iVar5;
 bool bVar6;
 byte local_c;
 if ((DAT_0000d60e & 0x40) == 0) {
  puVar2 = &DAT_0000b218;
  puVar4 = &DAT_0000b247;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
 }
 else {
  puVar2 = &DAT_0000b218;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  if (DAT_0000d603._1_1_ < 10) {
   DAT_0000b218 = DAT_0000d603._1_1_ + 0x30;
   bVar6 = DAT_0000d603._1_1_ == 0;
   if (bVar6) {
    DAT_0000b218 = ' ';
   }
  }
  else {
   bVar6 = true;
  }
  if (DAT_0000d603._2_1_ < 10) {
   if (((bVar6) && (DAT_0000d603._2_1_ != 0)) || (!bVar6)) {
    DAT_0000b219 = DAT_0000d603._2_1_ + 0x30;
   }
   else {
    DAT_0000b219 = ' ';
   }
  }
  pbVar1 = (byte *)((int)&DAT_0000d603 + 3);
  pcVar3 = &DAT_0000b21a;
  iVar5 = 6;
  do {
   if (*pbVar1 < 10) {
    *pcVar3 = *pbVar1 + 0x30;
   }
   pcVar3 = pcVar3 + 1;
   pbVar1 = pbVar1 + 1;
   iVar5 = iVar5 + -1;
  } while (iVar5 != 0);
 }
 if (((DAT_0000d60e & 0x20) == 0) || ((DAT_0000d60e & 0x40) == 0)) {
  DAT_0000b221 = 0;
 }
 else {
  DAT_0000b221 = 1;
 }
 sub_FFF25502();
 if ((local_c & 1) == 0) {
  DAT_0000b217 = DAT_0000b217 & 0xef;
 }
 else {
  DAT_0000b217 = DAT_0000b217 | 0x10;
 }
 if ((local_c & 2) == 0) {
  DAT_0000b217 = DAT_0000b217 & 0xdf;
 }
 else {
  DAT_0000b217 = DAT_0000b217 | 0x20;
 }
 if ((local_c & 4) == 0) {
  DAT_0000b217 = DAT_0000b217 & 0xbf;
 }
 else {
  DAT_0000b217 = DAT_0000b217 | 0x40;
 }
 if ((local_c & 8) == 0) {
  DAT_0000b217 = DAT_0000b217 & 0x7f;
 }
 else {
  DAT_0000b217 = DAT_0000b217 | 0x80;
 }
 return;
}

/* @@ 0xFFF27863 sub_FFF27863 | 120B | ghidra | callers(0):  */
void sub_FFF27863(void)
{
 byte bVar1;
 bool bVar2;
 char cVar3;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 if (((DAT_0000d3be & 0x80) == 0) && (bVar2 = sub_FFF2149F((uint)bVar1), bVar2)) {
  DAT_0000b2a2 = 1;
  cVar3 = sub_FFF214F3('\x01');
  DAT_0000b2a4 = (&DAT_fff9ba76)[(byte)(&DAT_0000c19a)[bVar1]];
  DAT_0000b2a3 = (undefined1)((cVar3 * 0x40 + 0x80) / 0xff);
 }
 else {
  DAT_0000b2a2 = 0;
  cVar3 = sub_FFF214F3('\x01');
  DAT_0000b2a3 = (undefined1)((cVar3 * 0x40 + 0x80) / 0xff);
  DAT_0000b2a4 = 0;
 }
 return;
}

/* @@ 0xFFF278DB sub_FFF278DB | 126B | ghidra | callers(0):  | strings: OFF  */
void sub_FFF278DB(void)
{
 byte bVar3;
 uint uVar1;
 uint uVar2;
 byte *pbVar4;
 undefined4 *puVar5;
 int iVar6;
 int iVar7;
 bVar3 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 uVar1 = (uint)bVar3;
 pbVar4 = &DAT_0000c17e + uVar1 * 3;
 iVar6 = 0;
 iVar7 = 3;
 puVar5 = (undefined4 *)&DAT_0000b2a2;
 do {
  if ((((uVar1 != 4) && (uVar1 != 6)) && (uVar1 != 5)) || (uVar2 = 0x10, iVar6 == 0)) {
   bVar3 = sub_FFF04C49(uVar1,(uint)*pbVar4);
   uVar2 = (uint)bVar3;
  }
  *puVar5 = *(undefined4 *)(&DAT_fff9ba7d + uVar2 * 4);
  iVar6 = iVar6 + 1;
  pbVar4 = pbVar4 + 1;
  puVar5 = puVar5 + 1;
  iVar7 = iVar7 + -1;
 } while (iVar7 != 0);
 DAT_0000b2ad._1_1_ = (&DAT_fff9ba7a)[DAT_0000d5ff];
 DAT_0000b2ad._2_1_ = *(undefined1 *)((int)&PTR_DAT_fff9bac1 + uVar1);
 return;
}

/* @@ 0xFFF27959 sub_FFF27959 | 268B | ghidra | callers(2): sub_FFF2685D, sub_FFF27A65 | strings: 280k;    0  */
void sub_FFF27959(byte *param_1)
{
 bool bVar1;
 char cVar4;
 uint uVar2;
 int iVar3;
 byte bVar5;
 uint uVar6;
 cVar4 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 if (cVar4 == '\a') {
  sub_FFF1AB07((char *)(param_1 + 5),"280k");
  sub_FFF1AB07((char *)(param_1 + 9),"   0 ");
  param_1[2] = 0x25;
  param_1[1] = 0x43;
  param_1[3] = 0;
  param_1[4] = 0;
  *param_1 = *param_1 | 0x80;
  *param_1 = *param_1 & 0xbf;
  *param_1 = *param_1 & 0xdf;
  *param_1 = *param_1 & 0xef;
  return;
 }
 sub_FFF2677D((uint)DAT_00003478,param_1 + 5,'\0');
 sub_FFF2677D((int)DAT_0000347c - (int)DAT_00003468 * (uint)DAT_00003466,param_1 + 9,'\x02');
 bVar1 = false;
 if (DAT_00003462 == '\0') {
  *param_1 = *param_1 | 0x80;
 }
 else {
  *param_1 = *param_1 & 0x7f;
 }
 uVar2 = (uint)DAT_00003464;
 if ((DAT_00003462 == '\0') || (cVar4 == '\x04')) {
  uVar6 = 600;
  bVar5 = 0x35;
 }
 else if (uVar2 < 0x1f5) {
  uVar6 = 0x32;
  bVar5 = 0x2d;
  bVar1 = true;
 }
 else {
  uVar6 = 0x96;
  bVar5 = 0x49;
  if (cVar4 == '\x03') {
   bVar5 = 0x39;
  }
 }
 if (uVar6 != 0 && (uVar6 != 0x80000000 || uVar2 != 0xffffffff)) {
  uVar2 = uVar2 / uVar6;
 }
 param_1[2] = (byte)uVar2 | 1;
 iVar3 = (int)DAT_00003470;
 if (uVar6 != 0 && (uVar6 != 0x80000000 || iVar3 != -1)) {
  iVar3 = iVar3 / (int)uVar6;
 }
 param_1[3] = (byte)iVar3;
 iVar3 = (int)DAT_00003472;
 if (uVar6 != 0 && (uVar6 != 0x80000000 || iVar3 != -1)) {
  iVar3 = iVar3 / (int)uVar6;
 }
 param_1[4] = (byte)iVar3;
 if ((DAT_0000d5a9 & 0x40) == 0) {
  *param_1 = *param_1 & 0xbf;
 }
 else {
  *param_1 = *param_1 | 0x40;
 }
 param_1[1] = bVar5;
 if (bVar1) {
  *param_1 = *param_1 | 0x20;
 }
 else {
  *param_1 = *param_1 & 0xdf;
 }
 if ((((DAT_0000d5f1 & 0x80) == 0) && (DAT_00003462 != '\0')) &&
  ((DAT_0000346c != '\0' || (DAT_0000346d != '\0')))) {
  bVar1 = true;
 }
 else {
  bVar1 = false;
 }
 if (bVar1) {
  *param_1 = *param_1 | 0x10;
 }
 else {
  *param_1 = *param_1 & 0xef;
 }
 return;
}

/* @@ 0xFFF27A65 sub_FFF27A65 | 215B | ghidra | callers(0):  | strings: 280k */
void sub_FFF27A65(void)
{
 char cVar2;
 uint uVar1;
 byte bVar3;
 uint uVar4;
 cVar2 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 uVar1 = (uint)cVar2;
 bVar3 = *(char *)((int)&PTR_DAT_fff9bac8 + uVar1) << 5;
 uVar4 = 0;
 if (uVar1 == 7) {
  DAT_0000b2a2 = DAT_0000b2a2 & 7 | bVar3;
  sub_FFF1AB07(&DAT_0000b2b1,"280k");
 }
 else {
  uVar4 = (uint)(DAT_0000d5f2 >> 4);
  DAT_0000b2a2 = DAT_0000b2a2 & 7 | bVar3 | ((&DAT_fff9bad0)[uVar4] & 3) << 3;
  sub_FFF2677D((uint)DAT_00003464,&DAT_0000b2b1,'\0');
 }
 sub_FFF27959(&DAT_0000b2a3);
 bVar3 = sub_FFF1A920(DAT_0000d5e9,uVar1,uVar4);
 if (bVar3 == 0xff) {
  DAT_0000b2a2 = DAT_0000b2a2 & 0xf9;
  return;
 }
 DAT_0000b2a2 = DAT_0000b2a2 & 0xf9 | ((&DAT_fff9bad3)[bVar3] & 3) << 1;
 return;
}

/* @@ 0xFFF27B3C sub_FFF27B3C | 398B | ghidra | callers(0):  */
void sub_FFF27B3C(void)
{
 char cVar1;
 bool bVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 undefined4 in_stack_ffffffe0;
 if ((DAT_0000c101 & 0x80) != 0) {
  in_stack_ffffffe0 = 0xfff27b53;
  iVar6 = sub_FFF36DD6();
  if (iVar6 == 0) {
   bVar2 = true;
   goto LAB_fff27b5b;
  }
 }
 bVar2 = false;
LAB_fff27b5b:
 puVar3 = &DAT_0000b2a2;
 for (iVar6 = 0x37; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 if (bVar2) {
  uVar9 = (DAT_0000c101 & 0x7f) >> 3;
 }
 else {
  uVar9 = 1;
  if ((DAT_0000d408 & 0x40) != 0) {
   uVar9 = (uint)DAT_0000c104;
  }
 }
 uVar10 = uVar9 & 3;
 if ((!bVar2) || ((DAT_0000aef9 & 0x80) != 0)) {
  pcVar4 = (&PTR_DAT_fff846e4)[uVar9];
  if (pcVar4 != (char *)0x0) {
   iVar6 = -1;
   do {
    if (iVar6 == 0) break;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    iVar6 = iVar6 + -1;
   } while (cVar1 != '\0');
   puVar3 = (&PTR_DAT_fff846e4)[uVar9];
   puVar5 = &DAT_0000b2a2;
   uVar9 = -iVar6 - 2U & 0xff;
   for (uVar7 = uVar9; uVar7 != 0; uVar7 = uVar7 - 1) {
    *puVar5 = *puVar3;
    puVar5 = puVar5 + 1;
    puVar3 = puVar3 + 1;
   }
   if (bVar2) {
    (&DAT_0000b2a2)[uVar9] = 0x20;
    pcVar4 = "SCAN";
    iVar6 = -1;
    do {
     if (iVar6 == 0) break;
     cVar1 = *pcVar4;
     pcVar4 = pcVar4 + 1;
     iVar6 = iVar6 + -1;
    } while (cVar1 != '\0');
    uVar9 = uVar9 + 1 & 0xff;
    puVar3 = &aScan;
    puVar5 = &DAT_0000b2a2 + uVar9;
    uVar7 = -iVar6 - 2U & 0xff;
    for (uVar8 = uVar7; uVar8 != 0; uVar8 = uVar8 - 1) {
     *puVar5 = *puVar3;
     puVar5 = puVar5 + 1;
     puVar3 = puVar3 + 1;
    }
    uVar9 = uVar9 + uVar7;
   }
   if (uVar10 == 1) {
    (&DAT_0000b2a2)[uVar9 & 0xff] = 0x3a;
    uVar9 = (uVar9 & 0xff) + 1 & 0xff;
    (&DAT_0000b2a2)[uVar9] = 0x20;
    *(undefined2 *)(&DAT_0000b2a2 + (uVar9 + 1 & 0xff)) =
      *(undefined2 *)(&DAT_fff9baf2 + (DAT_0000c100 & 6));
   }
  }
 }
 if (uVar10 == 1) {
  sub_FFF3A94D(&DAT_0000b2c4,0);
  in_stack_ffffffe0 = 0xfff27c3b;
  sub_FFF3A94D(&DAT_0000b2ce,1);
  DAT_0000b2d8 = 0x2d;
 }
 if (bVar2) {
  if (uVar10 != 0) {
   return;
  }
  sub_FFF2509E(&DAT_0000b2b4,DAT_0000c107,'\0','\x01',CONCAT13(1,(int3)in_stack_ffffffe0));
  sub_FFF28053(&DAT_0000b2b4,'\f','.','\t');
  DAT_0000b2bf = 0x12;
 }
 else {
  pcVar4 = "\x1fF";
  iVar6 = -1;
  do {
   if (iVar6 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   iVar6 = iVar6 + -1;
  } while (cVar1 != '\0');
  puVar3 = &DAT_fff9e98f;
  puVar5 = &DAT_0000b2bb;
  uVar9 = -iVar6 - 2U & 0xff;
  for (uVar10 = uVar9; uVar10 != 0; uVar10 = uVar10 - 1) {
   *puVar5 = *puVar3;
   puVar5 = puVar5 + 1;
   puVar3 = puVar3 + 1;
  }
  uVar9 = uVar9 + 7 & 0xff;
  (&DAT_0000b2b4)[uVar9] = 0x3a;
  (&DAT_0000b2b4)[uVar9 + 2 & 0xff] = 0x12;
 }
 DAT_0000b2c0 = *(undefined4 *)(&DAT_fff9bad6 + (uint)(DAT_0000c100 >> 5) * 4);
 return;
}

/* @@ 0xFFF27CCA sub_FFF27CCA | 72B | ghidra | callers(1): sub_FFF27D6B */
void sub_FFF27CCA(undefined1 *param_1,uint param_2,char param_3)
{
 undefined1 uVar1;
 undefined1 auStack_c [4];
 uVar1 = 0xe3;
 sub_FFF1A9E2(auStack_c,(uint)(ushort)(&DAT_fff885f6)[param_2 & 0xff]);
 sub_FFF25044(auStack_c,param_1,1,'\x03',CONCAT22(0x101,CONCAT11(6,uVar1)));
 if (param_3 == '\0') {
  param_1[3] = 0x17;
 }
 sub_FFF1AB07(param_1 + 5,"Hz");
 return;
}

/* @@ 0xFFF27D12 sub_FFF27D12 | 89B | ghidra | callers(1): sub_FFF27D6B */
void sub_FFF27D12(int param_1,uint param_2,char param_3,char param_4)
{
 ushort uVar1;
 undefined1 uVar2;
 undefined1 uVar3;
 undefined2 in_stack_ffffffee;
 undefined1 local_10;
 char local_f;
 uVar1 = (&DAT_fff8867c)[param_2 & 0xff];
 local_f = ((byte)((int)(uint)uVar1 >> 3) & 7) * '\x10' + ((byte)uVar1 & 7);
 local_10 = (undefined1)((int)(uint)uVar1 >> 6);
 sub_FFF2507E(&local_10,param_1,0,'\x03',CONCAT22(6,in_stack_ffffffee));
 uVar3 = 0x4e;
 uVar2 = 0x4e;
 if (param_3 != '\0') {
  uVar3 = 0x52;
 }
 if (param_4 != '\0') {
  uVar2 = 0x52;
 }
 *(undefined1 *)(param_1 + 3) = 0x2d;
 *(undefined1 *)(param_1 + 4) = uVar3;
 *(undefined1 *)(param_1 + 5) = uVar2;
 return;
}

/* @@ 0xFFF27D6B sub_FFF27D6B | 183B | ghidra | callers(0):  */
void sub_FFF27D6B(void)
{
 byte bVar1;
 byte *pbVar2;
 undefined1 *puVar3;
 undefined *puVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 uint uVar8;
 iVar6 = (uint)DAT_0000d5ad * 0x24;
 if ((DAT_0000c101 & 4) == 0) {
  uVar8 = (uint)DAT_0000d60f;
  pbVar2 = (byte *)sub_FFF23764((int)(&DAT_0000d3bf + (uint)DAT_0000d5ad * 9));
  bVar1 = *pbVar2;
  iVar7 = 9;
 }
 else {
  uVar8 = DAT_0000c101 & 3;
  iVar7 = 0xe;
  if ((DAT_0000aef9 & 0x80) == 0) {
   iVar7 = 0;
  }
  bVar1 = DAT_0000c102;
 }
 puVar3 = &DAT_0000b2a2;
 for (iVar5 = 0x14; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_0000b2b8;
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 if (iVar7 != 0) {
  if (uVar8 == 0) {
   iVar7 = iVar7 + 4;
  }
  puVar3 = &DAT_0000b2a2;
  puVar4 = &DAT_fff9baf8 + uVar8 * 0x12;
  for (iVar5 = iVar7; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar3 = *puVar4;
   puVar3 = puVar3 + 1;
   puVar4 = puVar4 + 1;
  }
 }
 if (uVar8 == 2) {
  sub_FFF27D12(0xb2b8,(uint)bVar1,((&DAT_0000d3c5)[iVar6] & 0x80) != 0,
        ((&DAT_0000d3c4)[iVar6] & 1) != 0);
  return;
 }
 sub_FFF27CCA(&DAT_0000b2b8,(uint)bVar1,iVar7 != 0);
 return;
}

/* @@ 0xFFF27E22 sub_FFF27E22 | 95B | ghidra | callers(0):  | strings: CSQL Digital Code */
void sub_FFF27E22(void)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined2 uVar4;
 undefined1 local_4 [4];
 uVar1 = sub_FFF1A9C9((uint)(byte)(&DAT_0000d3cd)[(uint)DAT_0000d5ad * 0x24]);
 local_4[0] = (undefined1)uVar1;
 puVar2 = &DAT_0000b2a2;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b2b8;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 uVar4 = 0x7e6a;
 sub_FFF1AB07(&DAT_0000b2a2,"CSQL Digital Code");
 sub_FFF2507E(local_4,&DAT_0000b2b8,1,'\x02',CONCAT22(6,uVar4));
 return;
}

/* @@ 0xFFF27E81 sub_FFF27E81 | 174B | ghidra | callers(0):  | strings: MIC GAIN: ; RF POWER:  */
void sub_FFF27E81(void)
{
 char *pcVar1;
 undefined1 *puVar2;
 char *pcVar3;
 undefined1 *puVar4;
 int iVar5;
 undefined2 uVar6;
 undefined1 auStack_c [4];
 pcVar1 = &DAT_0000b2a2;
 pcVar3 = "MIC GAIN: ";
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 DAT_0000b2ac = (undefined1)(((uint)DAT_0000c0d1 * 0x3c) / 0xff);
 uVar6 = 0x7eba;
 sub_FFF1A9E2(auStack_c,((uint)DAT_0000c0d1 * 100) / 0xff);
 sub_FFF2507E(auStack_c,&DAT_0000b2ad,0,'\x03',CONCAT22(0x106,uVar6));
 puVar2 = (undefined1 *)((int)&DAT_0000b2ad + 3);
 puVar4 = &DAT_fff9e8ef;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 pcVar1 = &DAT_0000b2b3;
 pcVar3 = "RF POWER: ";
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 DAT_0000b2bd = (undefined1)(((uint)DAT_0000d5bc * 0x3c) / 0xff);
 uVar6 = 0x7f0e;
 sub_FFF1A9E2(auStack_c,((uint)DAT_0000d5bc * 100) / 0xff);
 sub_FFF2507E(auStack_c,&DAT_0000b2be,0,'\x03',CONCAT22(0x106,uVar6));
 puVar2 = (undefined1 *)((int)&DAT_0000b2c0 + 1);
 puVar4 = &DAT_fff9e8ef;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 return;
}

/* @@ 0xFFF27F2F sub_FFF27F2F | 200B | ghidra | callers(0):  | strings: KEY SPEED:; CW PITCH:  */
void sub_FFF27F2F(void)
{
 char *pcVar1;
 undefined1 *puVar2;
 char *pcVar3;
 undefined1 *puVar4;
 int iVar5;
 undefined *puVar6;
 uint uVar7;
 uint uVar8;
 undefined2 uVar9;
 undefined1 auStack_c [4];
 pcVar1 = &DAT_0000b2a2;
 pcVar3 = "KEY SPEED:";
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 uVar7 = ((uint)DAT_0000c0d2 * 0x3c) / 0xf4;
 uVar8 = (uint)DAT_0000c0d2 * 7 + 0xff;
 puVar6 = &DAT_0000c738;
 if (uVar8 != 0) {
  puVar6 = (undefined *)(51000 / uVar8);
 }
 uVar8 = 0x4b0;
 if (((uint)puVar6 & 0xff) != 0) {
  uVar8 = 0x4b0 / ((uint)puVar6 & 0xff);
 }
 DAT_0000b2ac = (0x3c < uVar7) * '<' + (0x3c >= uVar7) * (char)uVar7;
 uVar9 = 0x7f80;
 sub_FFF1A9E2(auStack_c,uVar8 & 0xff);
 sub_FFF2507E(auStack_c,&DAT_0000b2ad,0,'\x03',CONCAT22(0x106,uVar9));
 puVar2 = (undefined1 *)((int)&DAT_0000b2ad + 3);
 puVar4 = &aWpm;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 pcVar1 = &DAT_0000b2b3;
 pcVar3 = "CW PITCH: ";
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 DAT_0000b2bd = (undefined1)
        ((((uint)(((int)(DAT_0000c0d3 - 300) / 5) * 0xff) / 0x78 & 0xff) * 0x3c) / 0xff);
 uVar9 = 0x7fd2;
 sub_FFF1A9E2(auStack_c,(uint)DAT_0000c0d3);
 sub_FFF2507E(auStack_c,&DAT_0000b2be,0,'\x03',CONCAT22(0x106,uVar9));
 puVar2 = (undefined1 *)((int)&DAT_0000b2c0 + 1);
 puVar4 = &aHz;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 return;
}

/* @@ 0xFFF27FF7 sub_FFF27FF7 | 19B | ghidra | callers(0):  */
void sub_FFF27FF7(void)
{
 char cVar1;
 cVar1 = sub_FFF11D35();
 DAT_0000b2a2 = cVar1 != '\0';
 return;
}

/* @@ 0xFFF2800A sub_FFF2800A | 47B | ghidra | callers(2): sub_FFF11B43, sub_FFF11C5D | strings:      */
void sub_FFF2800A(undefined1 *param_1,undefined1 *param_2,char param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = param_1;
 puVar2 = param_2;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 if ((param_3 != '\0') || (iVar3 = sub_FFF7B5FB(param_2 + 8,"    ",4), iVar3 != 0)) {
  param_1[8] = 0x2f;
  *(undefined4 *)(param_1 + 9) = *(undefined4 *)(param_2 + 8);
 }
 return;
}

/* @@ 0xFFF28039 sub_FFF28039 | 26B | ghidra | callers(4): sub_FFF11C5D, sub_FFF1208F, sub_FFF12159, sub_FFF121E0 */
void sub_FFF28039(undefined1 *param_1,undefined1 *param_2,uint param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 *param_1 = 0x28;
 puVar1 = param_1 + 1;
 for (uVar2 = param_3 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 (param_1 + 1)[param_3 & 0xff] = 0x29;
 return;
}

/* @@ 0xFFF28053 sub_FFF28053 | 19B | ghidra | callers(48): sub_FFF05DDC, sub_FFF0894A, sub_FFF0B146, sub_FFF14BFD, sub_FFF261D8 */
void sub_FFF28053(char *param_1,char param_2,char param_3,char param_4)
{
 for (; param_2 != '\0'; param_2 = param_2 + -1) {
  if (param_3 == *param_1) {
   *param_1 = param_4;
  }
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF28066 sub_FFF28066 | 182B | ghidra | callers(0):  */
void sub_FFF28066(void)
{
 int iVar1;
 byte bVar4;
 char cVar5;
 uint uVar2;
 undefined1 *puVar3;
 undefined1 *puVar6;
 DAT_0000b2a2 = DAT_000008ac;
 _DAT_0000b2a4 = 0;
 iVar1 = sub_FFF36DD6();
 if ((iVar1 == 0) || (bVar4 = sub_FFF36DC8(), bVar4 != 2)) {
  cVar5 = sub_FFF4382A('\x01');
  if ((cVar5 == '\0') || (DAT_000008ac == '\0')) {
   if (DAT_000008f9 == '\0') {
    uVar2 = sub_FFF3AEC4();
    if (uVar2 == 0xff) {
     uVar2 = 0x1f;
    }
    else if (uVar2 == 0) {
     if ((DAT_0000aef9 & 0x80) != 0) {
      _DAT_0000b2a4 = CONCAT11(1,DAT_0000b2a5);
     }
    }
    else if ((uVar2 == 0x3e) && (uVar2 = 0, (DAT_0000aef9 & 0x80) != 0)) {
     _DAT_0000b2a4 = CONCAT11(DAT_0000b2a4,1);
    }
   }
   else {
    uVar2 = DAT_000008af + 1;
   }
  }
  else {
   uVar2 = DAT_000008af + 1;
  }
  DAT_0000b2a3 = (undefined1)uVar2;
 }
 else {
  DAT_0000b2a3 = 0;
 }
 puVar3 = &DAT_0000b2aa;
 puVar6 = &DAT_000008bc;
 for (iVar1 = 0x3d; iVar1 != 0; iVar1 = iVar1 + -1) {
  *puVar3 = *puVar6;
  puVar3 = puVar3 + 1;
  puVar6 = puVar6 + 1;
 }
 DAT_0000b2a6 = *(undefined4 *)(&DAT_fff9bb2e + (uint)DAT_0000c0ff * 4);
 return;
}

/* @@ 0xFFF2811C sub_FFF2811C | 206B | ghidra | callers(0):  | strings:  10k 50k100k500k---  */
void sub_FFF2811C(void)
{
 sub_FFF3E78D(0xb1f9);
 return;
}

/* @@ 0xFFF28126 sub_FFF28126 | 80B | ghidra | callers(0):  */
void sub_FFF28126(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 uint uVar3;
 if (((DAT_00008d98 & 0x80) != 0) && (DAT_0000c10c != '\0')) {
  DAT_0000b2ba = 1;
  puVar1 = &DAT_0000b2a2;
  puVar2 = DAT_0000052c;
  for (uVar3 = (uint)DAT_00008d96 - (uint)DAT_00008d95 & 0xff; uVar3 != 0; uVar3 = uVar3 - 1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  sub_FFF28053(&DAT_0000b2a2,'\x18','0','\x0f');
 }
 return;
}

/* @@ 0xFFF28176 sub_FFF28176 | 93B | ghidra | callers(0):  */
void sub_FFF28176(void)
{
 DAT_0000b2a2 = DAT_0000b17d;
 DAT_0000b2a3 = DAT_0000b17e;
 DAT_0000b2a5 = DAT_0000b182;
 DAT_0000b2a6._1_1_ = DAT_0000b186;
 DAT_0000b2a6._3_1_ = DAT_0000b184;
 DAT_0000b2ab = DAT_0000b189;
 DAT_0000b2ad._0_1_ = DAT_0000b188;
 DAT_0000b2ad._1_1_ = DAT_0000b18b;
 DAT_0000b2a4 = DAT_0000b17f;
 DAT_0000b2a6._0_1_ = DAT_0000b183;
 DAT_0000b2a6._2_1_ = DAT_0000b187;
 DAT_0000b2aa = DAT_0000b185;
 DAT_0000b2ac = DAT_0000b18a;
 return;
}

/* @@ 0xFFF281D3 sub_FFF281D3 | 68B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF281D3(void)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 undefined *puVar4;
 int iVar5;
 puVar2 = &DAT_0000b28e;
 for (iVar5 = 0x14; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 pcVar3 = &DAT_fff84712 + (uint)DAT_0000c0d9 * 0x1c;
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 puVar2 = &DAT_0000b28e;
 puVar4 = &DAT_fff84712 + (uint)DAT_0000c0d9 * 0x1c;
 for (iVar5 = -2 - iVar5; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 return;
}

/* @@ 0xFFF28217 sub_FFF28217 | 24B | ghidra | callers(6): sub_FFF28281, sub_FFF2829F, sub_FFF282D5, sub_FFF282F3, sub_FFF28311 */
void sub_FFF28217(char *param_1,char *param_2,char param_3)
{
 char cVar1;
 for (; param_3 != '\0'; param_3 = param_3 + -1) {
  cVar1 = *param_2;
  param_2 = param_2 + 1;
  if (cVar1 == '0') {
   cVar1 = 'O';
  }
  *param_1 = cVar1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF2822F sub_FFF2822F | 29B | ghidra | callers(1): sub_FFF283AD */
void sub_FFF2822F(char *param_1,char *param_2,char param_3)
{
 char cVar1;
 for (; param_3 != '\0'; param_3 = param_3 + -1) {
  cVar1 = *param_2;
  param_2 = param_2 + 1;
  cVar1 = cVar1 + '0';
  if (cVar1 == '0') {
   cVar1 = 'O';
  }
  *param_1 = cVar1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF2824C sub_FFF2824C | 53B | ghidra | callers(0):  */
void sub_FFF2824C(char *param_1)
{
 sub_FFF1AB07(param_1,"C: .  -");
 sub_FFF2822F(param_1 + 2,&DAT_0000b1d8,'\x01');
 sub_FFF2822F(param_1 + 4,&DAT_0000b1d9,'\x02');
 sub_FFF2822F(param_1 + 7,&DAT_0000b1db,'\x03');
 return;
}

/* @@ 0xFFF28281 sub_FFF28281 | 30B | ghidra | callers(1): sub_FFF283AD */
void sub_FFF28281(char *param_1)
{
 char *pcVar1;
 sub_FFF1AB07(param_1,"M:");
 pcVar1 = sub_FFF1D6D6();
 sub_FFF28217(param_1 + 2,pcVar1,'\b');
 return;
}

/* @@ 0xFFF2829F sub_FFF2829F | 54B | ghidra | callers(1): sub_FFF283AD | strings: S: .  - */
void sub_FFF2829F(char *param_1)
{
 sub_FFF1AB07(param_1,"S: .  -");
 sub_FFF28217(param_1 + 2,&DAT_0000d945,'\x01');
 sub_FFF28217(param_1 + 4,&DAT_0000d946,'\x02');
 sub_FFF28217(param_1 + 7,&DAT_0000d948,'\x03');
 return;
}

/* @@ 0xFFF282D5 sub_FFF282D5 | 30B | ghidra | callers(1): sub_FFF284F7 | strings: USER AREA: */
void sub_FFF282D5(char *param_1)
{
 char *pcVar1;
 sub_FFF1AB07(param_1,"USER AREA:");
 pcVar1 = sub_FFF1D6CF();
 sub_FFF28217(param_1 + 10,pcVar1,'\b');
 return;
}

/* @@ 0xFFF282F3 sub_FFF282F3 | 30B | ghidra | callers(1): sub_FFF284F7 | strings: ADJ  AREA: */
void sub_FFF282F3(char *param_1)
{
 char *pcVar1;
 sub_FFF1AB07(param_1,"ADJ  AREA:");
 pcVar1 = sub_FFF1D6C8();
 sub_FFF28217(param_1 + 10,pcVar1,'\b');
 return;
}

/* @@ 0xFFF28311 sub_FFF28311 | 64B | ghidra | callers(1): sub_FFF283D4 | strings: IF DSP: .  -; 0123456789ABCDEF */
void sub_FFF28311(char *param_1)
{
 char acStack_14 [7];
 undefined1 local_d;
 undefined1 local_b;
 undefined1 local_a;
 char cStack_8;
 sub_FFF1AB07(acStack_14,"IF DSP: .  -");
 local_d = DAT_0000046c._1_1_;
 local_b = DAT_0000046c._2_1_;
 local_a = (undefined1)DAT_0000046c;
 cStack_8 = "0123456789ABCDEF"[DAT_0000046c._0_1_ & 0xf];
 sub_FFF28217(param_1,acStack_14,'\r');
 return;
}

