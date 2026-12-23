/* @@ 0xFFF2B8AD sub_FFF2B8AD | 977B | ghidra | callers(44): sub_FFF0911D, sub_FFF0BBF7, sub_FFF10333, sub_FFF2ACDD, sub_FFF2BEC1 */
void sub_FFF2B8AD(char param_1)
{
 uint uVar1;
 ushort uVar3;
 bool bVar4;
 char cVar5;
 int iVar2;
 undefined1 *puVar6;
 ushort uVar7;
 int iVar8;
 undefined1 *puVar9;
 uint uVar10;
 byte bVar11;
 uint uVar12;
 int iVar13;
 if (param_1 == '\0') {
  DAT_00003420 = *(ushort *)(&DAT_0000c4b8 + (uint)DAT_000036ad * 4);
  uVar7 = (ushort)(byte)(&DAT_fff855f4)[(uint)DAT_000036ad * 0xc];
  DAT_00003422 = (ushort)(((int)(uint)DAT_00003420 >> 2) << 2);
  goto LAB_fff2b9da;
 }
 if (param_1 != -1) {
  DAT_00003420 = DAT_00003428;
  DAT_00003422 = (ushort)(((int)(uint)DAT_00003428 >> 2) << 2);
 }
 uVar7 = (DAT_0000342a - DAT_00003422) + 1;
 uVar7 = (ushort)(4 < uVar7) * 4 + (4 >= uVar7) * uVar7;
 if (DAT_000036ad == 0x43) {
  uVar12 = sub_FFF6B46F();
joined_r0xfff2b904:
  if (uVar12 == 0) goto LAB_fff2b9da;
 }
 else {
  if (DAT_000036ad == 0x44) {
LAB_fff2b919:
   uVar12 = sub_FFF6B617();
   goto joined_r0xfff2b904;
  }
  uVar3 = DAT_00003422;
  if (DAT_000036ad == 0x3f) goto joined_r0xfff2b930;
  if (DAT_000036ad == 0x40) goto LAB_fff2b919;
  if (DAT_000036ad == 0x52) {
   uVar3 = sub_FFF4C767();
joined_r0xfff2b930:
   if (uVar3 == 0) goto LAB_fff2b9da;
  }
  else {
   if (DAT_000036ad == 0x4f) {
    uVar3 = sub_FFF5149F();
    goto joined_r0xfff2b930;
   }
   if (DAT_000036ad == 0x4b) {
    cVar5 = sub_FFF53EC5();
joined_r0xfff2b950:
    if (cVar5 == '\0') goto LAB_fff2b9da;
   }
   else {
    if (DAT_000036ad != 0x48) {
     if ((DAT_000036ad == 0x54) || (DAT_000036ad == 0x5e)) goto joined_r0xfff2b930;
     if (DAT_000036ad == 0x5f) {
      if (DAT_00003422 == 0) goto LAB_fff2b9da;
      goto LAB_fff2b994;
     }
     if (DAT_000036ad != 0x60) goto LAB_fff2b9da;
     cVar5 = sub_FFF559A0();
     goto joined_r0xfff2b950;
    }
    if (DAT_00003422 != 0) {
LAB_fff2b994:
     uVar7 = uVar7 + 2;
     goto LAB_fff2b9da;
    }
    bVar4 = sub_FFF4C5D2();
    if ((bVar4) || (DAT_0000342a < 2)) goto LAB_fff2b9da;
   }
  }
 }
 uVar7 = uVar7 + 1;
LAB_fff2b9da:
 puVar9 = &DAT_0000af8a;
 iVar8 = 0x98;
 do {
  *puVar9 = 0;
  puVar9 = puVar9 + 3;
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 uVar12 = 0;
 iVar13 = 0;
 for (iVar8 = 0; iVar8 < (int)(uint)uVar7; iVar8 = iVar8 + 1) {
  iVar2 = sub_FFF2B535(iVar8);
  if (iVar2 == 0) {
   uVar12 = uVar12 & 0xff;
   puVar9 = &DAT_0000af8a + uVar12 * 3;
   if ((((DAT_0000c0d9 == 0xa3) && (DAT_00003422 + uVar12 == (uint)DAT_0000342a)) ||
     ((DAT_0000c0d9 == 0xa4 && (DAT_00003422 + uVar12 == (uint)DAT_0000342a)))) ||
    ((DAT_0000c0d9 == 0x7e && (DAT_00003422 + uVar12 == (uint)DAT_0000342a)))) {
    puVar6 = (&PTR_DAT_fff855f8)[(uint)DAT_000036ad * 3] + 0xc;
    for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar9 = *puVar6;
     puVar9 = puVar9 + 1;
     puVar6 = puVar6 + 1;
    }
   }
   else {
    puVar6 = (&PTR_DAT_fff855f8)[(uint)DAT_000036ad * 3] + iVar13;
    for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar9 = *puVar6;
     puVar9 = puVar9 + 1;
     puVar6 = puVar6 + 1;
    }
   }
   uVar12 = uVar12 + 1;
  }
  iVar13 = iVar13 + 3;
 }
 if (param_1 == '\0') {
  DAT_00003424 = (short)uVar12 - 1U & 0xff;
  DAT_00003426 = DAT_00003424 + 1;
  uVar12 = sub_FFF3BE25((uint)DAT_0000c0d9);
  if (((uVar12 == 1) && ((&DAT_0000c65c)[(uint)DAT_000036ad * 3] != '\0')) &&
   (iVar8 = sub_FFF7B5FB(&DAT_0000af8a + (uint)DAT_00003420 * 3,
              &DAT_0000c65c + (uint)DAT_000036ad * 3,3), iVar8 != 0)) {
   uVar12 = 0;
   while( true ) {
    uVar10 = (uint)DAT_00003426;
    uVar1 = uVar12 & 0xffff;
    if (uVar10 <= uVar1) break;
    iVar8 = sub_FFF7B5FB(&DAT_0000af8a + uVar1 * 3,&DAT_0000c65c + (uint)DAT_000036ad * 3,3);
    if (iVar8 == 0) {
     uVar10 = (uint)DAT_00003426;
     break;
    }
    uVar12 = uVar1 + 1;
   }
   if (uVar1 < uVar10) {
    DAT_00003420 = (ushort)uVar12;
    DAT_00003422 = (ushort)(((int)uVar1 >> 2) << 2);
   }
  }
 }
 else {
  DAT_00003424 = DAT_0000342a;
  DAT_00003426 = 4;
 }
 uVar12 = (uint)DAT_00003424;
 DAT_00003420 = (uVar12 < DAT_00003420) * DAT_00003424 + (uVar12 >= DAT_00003420) * DAT_00003420;
 if (uVar12 < DAT_00003422) {
  DAT_00003422 = (ushort)(((int)uVar12 >> 2) << 2);
 }
 sub_FFF28759('\0');
 bVar11 = (byte)DAT_00003422;
 if (DAT_0000c0d9 == 0x6c) {
  sub_FFF2C54B((uint)bVar11);
  return;
 }
 if (DAT_0000c0d9 == 0x34) {
  sub_FFF6B4D7(DAT_00003420,DAT_00003422);
  return;
 }
 if (DAT_0000c0d9 == 0x35) {
  sub_FFF6B68D(DAT_00003420,(uint)DAT_00003422);
  return;
 }
 if ((DAT_0000c0d9 == 0x72) || (DAT_0000c0d9 == 0x73)) {
  sub_FFF6B6E0(DAT_00003420,DAT_00003422);
  return;
 }
 if (((DAT_0000c0d9 == 0x87) || (DAT_0000c0d9 == 0x98)) ||
  ((DAT_0000c0d9 == 0x9d || (DAT_0000c0d9 == 0xa6)))) {
  sub_FFF509AB(bVar11);
  return;
 }
 if ((DAT_0000c0d9 == 0x8e) || (DAT_0000c0d9 == 0xa4)) {
  sub_FFF509CB(DAT_00003422);
  return;
 }
 if (DAT_0000c0d9 == 0x9e) {
  sub_FFF4C65B((uint)DAT_00003422);
  return;
 }
 if ((((DAT_0000c0d9 == 0x88) || (DAT_0000c0d9 == 0x99)) || (DAT_0000c0d9 == 0xa7)) ||
  (DAT_0000c0d9 == 0xa3)) {
  sub_FFF5361D(bVar11);
  return;
 }
 if (((DAT_0000c0d9 == 0x89) || (DAT_0000c0d9 == 0x9a)) || (DAT_0000c0d9 == 0x8d)) {
  sub_FFF5665B(DAT_00003422);
  return;
 }
 if (((DAT_0000c0d9 == 0x8a) || (DAT_0000c0d9 == 0x9b)) || (DAT_0000c0d9 == 0x9f)) {
  sub_FFF53078(DAT_00003422);
  return;
 }
 if (DAT_0000c0d9 == 0x85) {
  sub_FFF4BD36(DAT_00003422);
  return;
 }
 if ((DAT_0000c0d9 == 0x86) || (DAT_0000c0d9 == 0xa1)) {
  sub_FFF4BD5A((uint)DAT_00003422);
  return;
 }
 if (DAT_0000c0d9 == 0xa2) {
  sub_FFF4E02F((uint)DAT_00003422);
  return;
 }
 if ((((DAT_0000c0d9 == 0x7a) || (DAT_0000c0d9 == 0x7f)) || (DAT_0000c0d9 == 0x80)) ||
  ((DAT_0000c0d9 == 0x81 || (DAT_0000c0d9 == 0x82)))) {
  sub_FFF5509B(bVar11);
  return;
 }
 if ((DAT_0000c0d9 == 0x7b) || (DAT_0000c0d9 == 0x7e)) {
  sub_FFF550AD(bVar11);
  return;
 }
 return;
}

/* @@ 0xFFF2BC7E sub_FFF2BC7E | 386B | ghidra | callers(3): sub_FFF0BBF7, sub_FFF38DB3, sub_FFF3BBBE */
uint sub_FFF2BC7E(char param_1,char param_2)
{
 byte bVar1;
 bool bVar2;
 char cVar6;
 uint uVar3;
 uint uVar4;
 undefined4 uVar5;
 undefined1 *puVar7;
 int iVar8;
 uint uVar9;
 uint uVar10;
 ushort uVar11;
 uVar4 = (uint)DAT_0000341e;
 iVar8 = uVar4 * 0x20;
 switch((&DAT_fff81d36)[iVar8]) {
 case 7:
 case 8:
 case 9:
 case 0x10:
  uVar11 = 0;
  bVar2 = false;
  if ((((uVar4 == 0xa8) || (uVar4 == 0xa9)) || (uVar4 == 0xaa)) || (uVar4 == 0xab)) {
   cVar6 = sub_FFF4B21E(&DAT_0000c3ab + (uint)DAT_0000b152 * 2);
   uVar3 = (uint)cVar6;
   if (param_1 != '\0') {
    bVar2 = true;
    uVar11 = (ushort)(((int)(uint)DAT_0000b153 >> 2) << 2);
   }
  }
  else {
   uVar3 = (uint)(byte)*(&PTR_DAT_fff81d1c)[uVar4 * 8];
  }
  puVar7 = &DAT_0000af8a;
  uVar9 = (uint)(byte)(&DAT_fff81d28)[iVar8];
  bVar1 = (&DAT_fff81d2c)[iVar8];
  iVar8 = 0x98;
  do {
   *puVar7 = 0;
   *(undefined2 *)(puVar7 + 1) = 0xffff;
   puVar7 = puVar7 + 3;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
  uVar10 = 0;
  DAT_00003420 = 0;
  uVar4 = uVar3;
  for (; uVar9 = uVar9 & 0xff, uVar9 <= bVar1; uVar9 = uVar9 + 1) {
   if ((((DAT_0000341e != 0x12) || ((DAT_0000af1c & 1) == 0)) ||
     (((DAT_0000af1d & 0x80) == 0 || (uVar9 != 1)))) &&
    (((DAT_0000341e != 0x92 || (uVar9 != 1)) || (uVar4 = sub_FFF2BEA3(), uVar4 == 0)))) {
    uVar10 = uVar10 & 0xff;
    *(short *)((int)&DAT_0000af8b + uVar10 * 3) = (short)uVar9;
    if (uVar9 == uVar3) {
     DAT_00003420 = (ushort)uVar10;
    }
    uVar10 = uVar10 + 1;
   }
  }
  if (param_2 == '\0') {
   if (!bVar2) {
    uVar11 = (ushort)(((int)(uint)DAT_00003420 >> 2) << 2);
   }
   DAT_00003422 = uVar11 & 0xff;
  }
  DAT_00003424 = (short)uVar10 - 1U & 0xff;
  DAT_00003426 = DAT_00003424 + 1;
  break;
 case 10:
 case 0xb:
 case 0xc:
 case 0xd:
 case 0x11:
  if ((param_1 == '\0') && (param_2 == '\0')) {
   DAT_00003420 = 0;
   DAT_00003422 = 0;
   if ((uVar4 == 0x7b) || (uVar4 == 0x7e)) {
    uVar4 = sub_FFF2CB80(DAT_0000341e);
   }
  }
 }
 if (DAT_0000341e == 0xff) {
  uVar4 = sub_FFF55D37((uint)(byte)DAT_00003422);
 }
 if (param_2 == '\0') {
  uVar5 = sub_FFF28759('\0');
  return uVar5;
 }
 return uVar4;
}

/* @@ 0xFFF2BE00 sub_FFF2BE00 | 8B | ghidra | callers(2): sub_FFF2C1F5, sub_FFF2C2D2 */
void sub_FFF2BE00(void)
{
 (*(code *)(&PTR_sub_FFF3CB75_fff81d30)[(uint)DAT_0000341e * 8])();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF2BE08 sub_FFF2BE08 | 25B | ghidra | callers(11): sub_FFF081D0, sub_FFF0855F, sub_FFF0871A, sub_FFF0911D, sub_FFF0A0CE */
void sub_FFF2BE08(uint param_1)
{
 (*(code *)(&PTR_sub_FFF3CB75_fff81d30)[(param_1 & 0xffff) * 8])();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF2BE21 sub_FFF2BE21 | 50B | ghidra | callers(29): sub_FFF11C5D, sub_FFF1208F, sub_FFF12159, sub_FFF121E0, sub_FFF145D5 */
undefined1 sub_FFF2BE21(void)
{
 undefined1 uVar1;
 if ((DAT_0000c0d9 == 0x26) && ((DAT_0000341e == 0x79 || (DAT_0000341e == 0x7a)))) {
  uVar1 = DAT_0000b153;
 }
 else {
  uVar1 = DAT_0000c336;
 }
 return uVar1;
}

/* @@ 0xFFF2BE53 sub_FFF2BE53 | 22B | ghidra | callers(1): sub_FFF3BBBE */
void sub_FFF2BE53(void)
{
 DAT_0000b152 = sub_FFF2BE69();
 DAT_0000b153 = DAT_0000c336;
 return;
}

/* @@ 0xFFF2BE69 sub_FFF2BE69 | 18B | ghidra | callers(3): sub_FFF1C175, sub_FFF2BE53, sub_FFF2BE7B */
undefined1 sub_FFF2BE69(void)
{
 undefined1 uVar1;
 uVar1 = DAT_0000c335;
 if (DAT_0000c336 == '\0') {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF2BE7B sub_FFF2BE7B | 40B | ghidra | callers(16): sub_FFF10FAE, sub_FFF26956, sub_FFF288CC, sub_FFF306E7, sub_FFF312EB */
undefined1 sub_FFF2BE7B(void)
{
 undefined1 uVar1;
 if ((DAT_0000c0d9 == 0x26) && ((DAT_0000341e == 0x79 || (DAT_0000341e == 0x7a)))) {
  return DAT_0000b152;
 }
 uVar1 = sub_FFF2BE69();
 return uVar1;
}

/* @@ 0xFFF2BEA3 sub_FFF2BEA3 | 30B | ghidra | callers(2): sub_FFF2BC7E, sub_FFF2C8DA */
undefined4 sub_FFF2BEA3(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_0000c348 == '\x01') && (cVar1 = sub_FFF2C8C0(), '\x03' < cVar1)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF2BEC1 sub_FFF2BEC1 | 62B | ghidra | callers(2): sub_FFF2BEFF, sub_FFF2C025 */
void sub_FFF2BEC1(void)
{
 uint uVar1;
 uVar1 = sub_FFF3BE25((uint)DAT_0000c0d9);
 if (uVar1 == 2) {
  sub_FFF2B8AD(-1);
  return;
 }
 if ((DAT_0000c0d9 == 0x26) && (DAT_0000341e == 0xff)) {
  sub_FFF55D37((uint)(byte)DAT_00003422);
  return;
 }
 return;
}

/* @@ 0xFFF2BEFF sub_FFF2BEFF | 294B | ghidra | callers(1): sub_FFF0FCB8 */
bool sub_FFF2BEFF(uint param_1,uint param_2)
{
 uint uVar1;
 byte bVar2;
 uint uVar3;
 int iVar4;
 uint uVar5;
 int iVar6;
 iVar4 = (int)(uint)DAT_00003422 >> 2;
 uVar1 = (uint)DAT_00003420;
 uVar3 = param_1 & 0xff;
 if ((DAT_0000c0d9 != 0x26) || (iVar6 = sub_FFF2C26A((char)DAT_0000341e), iVar6 == 0)) {
  if (iVar4 == (int)uVar1 >> 2) {
   if ((DAT_000036ad == 0xff) || (((&DAT_fff855fc)[(uint)DAT_000036ad * 0xc] & 0x80) == 0)) {
    uVar3 = sub_FFF1AE3C((uint)DAT_00003420,0,(uint)DAT_00003424,param_2 & 0xff,uVar3);
   }
   else {
    uVar3 = sub_FFF1AE0B((uint)DAT_00003420,0,(uint)DAT_00003424,param_2 & 0xff,uVar3);
   }
   uVar5 = ((int)uVar3 >> 2) << 2;
   DAT_00003422 = (ushort)uVar5;
   iVar6 = (int)(uVar5 & 0xffff) >> 2;
   DAT_00003420 = (ushort)uVar3;
  }
  else {
   if (uVar3 == 0) {
    uVar3 = (uint)(ushort)(DAT_00003422 + 3);
    uVar5 = (uint)DAT_00003424;
    uVar3 = (uVar3 < uVar5) * uVar3 + (uVar3 >= uVar5) * uVar5;
   }
   else {
    uVar3 = (uint)DAT_00003422;
   }
   DAT_00003420 = (ushort)uVar3;
   iVar6 = iVar4;
  }
  if (DAT_0000c0d9 == 0x26) {
   bVar2 = sub_FFF3BD89(0x26);
   if ((bVar2 == 3) && (DAT_00003420 != uVar1)) {
    sub_FFF2C1F5((uint)DAT_00003420);
   }
   if ((((DAT_0000341e == 0xa8) || (DAT_0000341e == 0xa9)) || (DAT_0000341e == 0xaa)) ||
    (DAT_0000341e == 0xab)) {
    sub_FFF2C9FF((uint)(byte)DAT_00003420);
   }
  }
  else if (((uVar3 & 0xffff) != uVar1) && (DAT_000036ad != 0xff)) {
   sub_FFF2B808();
  }
  if (iVar6 != iVar4) {
   sub_FFF2BEC1();
   sub_FFF28759('\0');
  }
 }
 return uVar1 != DAT_00003420;
}

/* @@ 0xFFF2C025 sub_FFF2C025 | 173B | ghidra | callers(3): sub_FFF0FCB8, sub_FFF1FA15, sub_FFF1FA3D */
undefined4 sub_FFF2C025(char param_1,uint param_2,char param_3)
{
 uint uVar1;
 ushort uVar3;
 short sVar4;
 uint uVar2;
 ushort uVar5;
 undefined4 uVar6;
 uVar6 = 0;
 if ((int)(uint)DAT_00003424 >> 2 != 0) {
  uVar1 = (uint)DAT_00003422;
  uVar2 = (uint)DAT_000036ad;
  uVar3 = (ushort)((int)uVar1 >> 2);
  uVar5 = (ushort)((int)(uint)DAT_00003424 >> 2);
  if ((uVar2 == 0xff) ||
   (((param_1 != '\0' || (((&DAT_fff855fc)[uVar2 * 0xc] & 0x80) == 0)) &&
    ((param_1 == '\0' || ((((&DAT_fff855fc)[uVar2 * 0xc] & 0x40) == 0 || (param_3 != '\0')))))))
   ) {
   sVar4 = sub_FFF1B444(uVar3,0,uVar5,param_2 & 0xff);
   uVar2 = (uint)sVar4;
  }
  else {
   uVar3 = sub_FFF1ADA0(uVar3,0,uVar5,param_2 & 0xff);
   uVar2 = (uint)uVar3;
  }
  if (uVar2 != (int)uVar1 >> 2) {
   uVar6 = 1;
   DAT_00003422 = (ushort)(uVar2 << 2);
   if ((DAT_000036ad == 0x5c) || (DAT_000036ad == 0x61)) {
    DAT_00003420 = DAT_00003422;
   }
   sub_FFF28759('\0');
   sub_FFF2BEC1();
  }
 }
 return uVar6;
}

/* @@ 0xFFF2C0D2 sub_FFF2C0D2 | 25B | ghidra | callers(3): sub_FFF1F93E, sub_FFF1F9CC, sub_FFF1FA91 */
bool sub_FFF2C0D2(uint param_1)
{
 return (uint)DAT_00003422 + (param_1 & 0xff) <= (uint)DAT_00003424;
}

/* @@ 0xFFF2C0EB sub_FFF2C0EB | 91B | ghidra | callers(1): sub_FFF1F93E */
undefined4 sub_FFF2C0EB(uint param_1,undefined1 *param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 *param_2 = 1;
 uVar4 = (uint)DAT_00003422;
 uVar1 = (uint)DAT_00003426;
 if (uVar1 <= uVar4) {
  uVar3 = uVar4;
  if (uVar1 != 0) {
   uVar3 = uVar4 / uVar1;
  }
  uVar4 = uVar4 - uVar3 * uVar1;
 }
 iVar5 = ((uVar4 & 0xffff) + (param_1 & 0xff)) * 3;
 uVar4 = (uint)*(ushort *)((int)&DAT_0000af8b + iVar5);
 if ((&DAT_0000af8a)[iVar5] == '\x03') {
  uVar2 = sub_FFF2C146(uVar4,param_2);
 }
 else {
  if ((&DAT_0000af8a)[iVar5] != '\x01') {
   return 0;
  }
  uVar2 = sub_FFF3C0CE(uVar4,param_2);
 }
 return uVar2;
}

/* @@ 0xFFF2C146 sub_FFF2C146 | 27B | ghidra | callers(1): sub_FFF2C0EB */
undefined4 sub_FFF2C146(uint param_1,undefined1 *param_2)
{
 undefined4 uVar1;
 if ((code *)(&PTR_sub_FFF3413B_fff7faf0)[(param_1 & 0xffff) * 3] == (code *)0x0) {
  *param_2 = 1;
  return 0;
 }
 uVar1 = (*(code *)(&PTR_sub_FFF3413B_fff7faf0)[(param_1 & 0xffff) * 3])(param_2);
 return uVar1;
}

/* @@ 0xFFF2C161 sub_FFF2C161 | 126B | ghidra | callers(1): sub_FFF1F998 */
void sub_FFF2C161(ushort param_1)
{
 char cVar1;
 uint uVar2;
 ushort uVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 DAT_00003420 = (param_1 & 0xff) + DAT_00003422;
 sub_FFF2B808();
 uVar4 = (uint)DAT_00003420;
 uVar2 = (uint)DAT_00003426;
 if (uVar2 <= uVar4) {
  uVar5 = uVar4;
  if (uVar2 != 0) {
   uVar5 = uVar4 / uVar2;
  }
  uVar4 = uVar4 - uVar5 * uVar2;
 }
 iVar6 = (uVar4 & 0xffff) * 3;
 cVar1 = (&DAT_0000af8a)[iVar6];
 if (cVar1 == '\x01') {
  uVar3 = *(ushort *)((int)&DAT_0000af8b + iVar6);
 }
 else {
  if (cVar1 != '\x02') {
   if (cVar1 == '\x03') {
    (*(code *)(&PTR_sub_FFF34127_fff7faec)[(uint)*(ushort *)((int)&DAT_0000af8b + iVar6) * 3])()
    ;
    return;
   }
   return;
  }
  DAT_0000341e = *(undefined2 *)((int)&DAT_0000af8b + iVar6);
  uVar3 = 0x26;
 }
 sub_FFF3C0ED(uVar3);
 return;
}

/* @@ 0xFFF2C1DF sub_FFF2C1DF | 22B | ghidra | callers(2): sub_FFF239AC, sub_FFF2C2CD */
void sub_FFF2C1DF(ushort param_1)
{
 DAT_00003420 = (param_1 & 0xff) + DAT_00003422;
 sub_FFF2B808();
 return;
}

/* @@ 0xFFF2C1F5 sub_FFF2C1F5 | 117B | ghidra | callers(2): sub_FFF2BEFF, sub_FFF2C291 */
void sub_FFF2C1F5(uint param_1)
{
 uint uVar1;
 char cVar2;
 byte bVar3;
 uVar1 = (uint)DAT_0000341e;
 bVar3 = (byte)*(undefined2 *)((int)&DAT_0000af8b + (param_1 & 0xffff) * 3);
 if ((((uVar1 == 0xa8) || (uVar1 == 0xa9)) || (uVar1 == 0xaa)) || (uVar1 == 0xab)) {
  cVar2 = sub_FFF4B21E((char *)&DAT_0000b154);
  if ((uint)bVar3 == (int)cVar2) {
   *(undefined2 *)(&PTR_DAT_fff81d1c)[(uint)DAT_0000341e * 8] = DAT_0000b154;
  }
  else {
   sub_FFF4B230((&PTR_DAT_fff81d1c)[(uint)DAT_0000341e * 8],bVar3);
  }
 }
 else {
  *(&PTR_DAT_fff81d1c)[uVar1 * 8] = bVar3;
 }
 sub_FFF2BE00();
 return;
}

/* @@ 0xFFF2C26A sub_FFF2C26A | 39B | ghidra | callers(3): sub_FFF1FA91, sub_FFF2BEFF, sub_FFF37AED */
undefined4 sub_FFF2C26A(char param_1)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((param_1 == -0x72) || (param_1 == -0x73)) && (cVar1 = sub_FFF1D6DD(), cVar1 == '\x05')) &&
  ((DAT_0000d5a8 & 0x80) != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF2C291 sub_FFF2C291 | 99B | ghidra | callers(1): sub_FFF1FB1D */
void sub_FFF2C291(byte param_1)
{
 uint uVar1;
 uVar1 = (uint)(ushort)(DAT_00003422 + (ushort)param_1);
 if (DAT_0000341e != 0x91) {
  sub_FFF2C1F5(uVar1);
  sub_FFF3BF6F();
  return;
 }
 if ((uint)DAT_0000c348 != (uVar1 & 0xff)) {
  sub_FFF2C1F5(uVar1);
 }
 sub_FFF2C86F();
 return;
}

/* @@ 0xFFF2C2CD sub_FFF2C2CD | 5B | ghidra | callers(0):  */
void sub_FFF2C2CD(ushort param_1)
{
 sub_FFF2C1DF(param_1 & 0xff);
 return;
}

/* @@ 0xFFF2C2D2 sub_FFF2C2D2 | 297B | ghidra | callers(3): sub_FFF0FD07, sub_FFF1FB33, sub_FFF1FB53 */
bool sub_FFF2C2D2(byte param_1,byte param_2)
{
 uint uVar1;
 short sVar2;
 uint uVar3;
 uint uVar4;
 short sVar5;
 char cVar7;
 bool bVar8;
 int iVar6;
 int iVar9;
 uint uVar10;
 short sVar11;
 undefined3 in_stack_ffffffe9;
 uVar3 = (uint)DAT_00003420;
 uVar4 = (uint)DAT_0000341e;
 iVar9 = uVar4 * 0x20;
 uVar1 = (uint)param_1;
 uVar10 = (uint)param_2;
 bVar8 = false;
 if ((byte)(&DAT_fff81d34)[iVar9] <= uVar3) {
  return false;
 }
 if ((uVar4 == 0x81) || (uVar4 == 0xf4)) {
  if (uVar1 == 0) {
   uVar10 = -uVar10;
  }
  sVar2 = *(short *)(&PTR_DAT_fff81d1c)[uVar4 * 8];
  sVar11 = 0;
  if (sVar2 != 0x7fff) {
   sVar11 = (short)uVar10 + sVar2;
   sVar5 = *(short *)(&DAT_fff81d28 + iVar9);
   if ((sVar11 < *(short *)(&DAT_fff81d28 + iVar9)) ||
    (sVar5 = *(short *)(&DAT_fff81d2c + iVar9), *(short *)(&DAT_fff81d2c + iVar9) < sVar11)) {
    sVar11 = sVar5;
   }
  }
  if (sVar2 != sVar11) {
   *(short *)(&PTR_DAT_fff81d1c)[uVar4 * 8] = sVar11;
   bVar8 = true;
   goto LAB_fff2c3f3;
  }
 }
 else if (uVar4 == 0x99) {
  bVar8 = sub_FFF2CACF(&DAT_0000c350,uVar3 & 0xff,uVar10,uVar1);
 }
 else if ((((uVar4 == 0xac) || (uVar4 == 0xad)) || (uVar4 == 0xae)) || (uVar4 == 0xaf)) {
  bVar8 = sub_FFF2CA39(uVar3 & 0xff,param_2,uVar1);
 }
 else {
  cVar7 = (char)DAT_00003420;
  if (uVar4 == 0x7b) {
   bVar8 = sub_FFF2CBB1(cVar7,uVar1,param_2);
  }
  else if (uVar4 == 0x7e) {
   bVar8 = sub_FFF2CBC6(cVar7,uVar1,param_2);
  }
  else if (uVar4 == 0xf9) {
   bVar8 = sub_FFF554C7(cVar7,uVar1,param_2);
  }
  else if (uVar4 == 0xfc) {
   bVar8 = sub_FFF555B3(cVar7,uVar1,param_2);
  }
  else {
   iVar6 = (uVar4 + uVar3 & 0xffff) * 0x20;
   if (uVar3 == (byte)(&DAT_fff81d35)[iVar6]) {
    iVar9 = iVar6;
   }
   if ((&DAT_fff81d20)[iVar9] == '\x02') {
    bVar8 = sub_FFF0FED0(*(ushort **)((int)&PTR_DAT_fff81d1c + iVar9),
              *(ushort *)(&DAT_fff81d28 + iVar9),*(ushort *)(&DAT_fff81d2c + iVar9),
              (ushort)param_2,CONCAT13(param_1,in_stack_ffffffe9));
   }
   else {
    bVar8 = sub_FFF0FE8B((byte *)*(ushort **)((int)&PTR_DAT_fff81d1c + iVar9),
              (&DAT_fff81d28)[iVar9],(&DAT_fff81d2c)[iVar9],param_2,
              CONCAT13(param_1,in_stack_ffffffe9));
   }
  }
 }
 if (bVar8 == false) {
  return false;
 }
LAB_fff2c3f3:
 sub_FFF2BE00();
 return bVar8;
}

/* @@ 0xFFF2C3FB sub_FFF2C3FB | 51B | ghidra | callers(3): sub_FFF1FB33, sub_FFF1FB53, sub_FFF1FB8A */
undefined4 sub_FFF2C3FB(ushort param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((param_1 & 0xff) < (ushort)(byte)(&DAT_fff81d34)[(uint)DAT_0000341e * 0x20]) &&
  ((param_1 & 0xff) != DAT_00003420)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_00003420 = param_1 & 0xff;
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2C42E sub_FFF2C42E | 29B | ghidra | callers(4): sub_FFF1FBA0, sub_FFF31B98, sub_FFF32554, sub_FFF326D1 */
undefined4 sub_FFF2C42E(ushort param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((0xab < param_1) && (param_1 < 0xb0)) || ((0x7a < param_1 && (param_1 < 0x80)))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2C44B sub_FFF2C44B | 77B | ghidra | callers(1): sub_FFF1FBCB */
void sub_FFF2C44B(void)
{
 if ((DAT_0000341e == 0x7b) || (DAT_0000341e == 0x7e)) {
  sub_FFF2CBE2(DAT_0000341e,0xb152);
  sub_FFF3BF6F();
  return;
 }
 if ((((DAT_0000341e == 0xac) || (DAT_0000341e == 0xad)) || (DAT_0000341e == 0xae)) ||
  (DAT_0000341e == 0xaf)) {
  sub_FFF2CAB4((uint)DAT_0000b152);
  do {
   sub_FFF3BF6F();
  } while (DAT_0000c0d9 != 0x6d);
 }
 return;
}

/* @@ 0xFFF2C498 sub_FFF2C498 | 163B | ghidra | callers(2): sub_FFF2C64A, sub_FFF34181 */
undefined4 sub_FFF2C498(uint param_1)
{
 uint uVar1;
 uint uVar2;
 int local_10;
 int local_c;
 if ((&DAT_0000c1c0)[(param_1 & 0xff) * 2] == 0) {
  sub_FFF295CD(&local_c,&local_10,param_1 & 0xff);
  if (local_c == 0) {
   if (((local_10 != 0) && (uVar1 = sub_FFF0E548(local_10 - 1,'\0'), (uVar1 & 0x80) != 0)) &&
    ((uVar1 & 0x7f) == 0)) {
    return 1;
   }
  }
  else if (local_10 == 0) {
   uVar1 = sub_FFF0E548(local_c + 1U,'\0');
   if (((uVar1 & 0x80) != 0) && (*(char *)((uVar1 & 0x7f) * 8 + 0x6f0) == -1)) {
    return 1;
   }
  }
  else {
   uVar1 = sub_FFF0E548(local_c + 1U,'\0');
   uVar2 = sub_FFF0E548(local_10 - 1,'\0');
   if (local_10 - 1U < local_c + 1U) {
    return 1;
   }
   if ((((uVar1 & 0x80) != 0) && ((uVar2 & 0x80) != 0)) && ((uVar1 & 0x7f) == (uVar2 & 0x7f))) {
    return 1;
   }
  }
 }
 return 0;
}

/* @@ 0xFFF2C53B sub_FFF2C53B | 16B | ghidra | callers(1): sub_FFF3BAE0 */
void sub_FFF2C53B(void)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 undefined2 *puVar4;
 char *pcVar5;
 uint uVar6;
 int iVar7;
 int iVar8;
 undefined4 in_stack_ffffffe0;
 undefined4 uVar9;
 uVar6 = ((int)(uint)DAT_0000c5ac >> 2 & 0x3fU) << 2;
 iVar8 = 4;
 iVar7 = 0;
 puVar4 = &DAT_000008fc;
 do {
  uVar6 = uVar6 & 0xff;
  if (uVar6 < 0x1e) {
   uVar1 = (&DAT_0000c1c0)[uVar6 * 2];
   *puVar4 = (short)uVar6;
   pcVar5 = (char *)(iVar7 + 0x904);
   if (uVar1 == 0) {
    pcVar2 = pcVar5;
    for (iVar3 = 0x17; iVar3 != 0; iVar3 = iVar3 + -1) {
     *pcVar2 = ' ';
     pcVar2 = pcVar2 + 1;
    }
    *(undefined1 *)(iVar7 + 0x90f) = 0x2d;
   }
   else {
    uVar9 = CONCAT13(1,(int3)in_stack_ffffffe0);
    sub_FFF2509E(pcVar5,uVar1,'\x01','\x01',uVar9);
    *(undefined1 *)(iVar7 + 0x90f) = 0x2d;
    sub_FFF2509E((undefined1 *)(iVar7 + 0x910),(&DAT_0000c1c4)[uVar6 * 2],'\x01','\x01',
          CONCAT13(1,(int3)uVar9));
   }
   in_stack_ffffffe0 = 0xfff2c5d5;
   sub_FFF28053(pcVar5,'\x17',' ','\x04');
  }
  else {
   *puVar4 = 0xffff;
  }
  uVar6 = uVar6 + 1;
  puVar4 = puVar4 + 1;
  iVar7 = iVar7 + 0x17;
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 return;
}

/* @@ 0xFFF2C54B sub_FFF2C54B | 152B | ghidra | callers(5): sub_FFF2B8AD, sub_FFF2C53B, sub_FFF2C5E3, sub_FFF2C6C0, sub_FFF2DA5A */
void sub_FFF2C54B(uint param_1)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 undefined2 *puVar4;
 char *pcVar5;
 uint uVar6;
 int iVar7;
 int iVar8;
 undefined4 in_stack_ffffffe0;
 undefined4 uVar9;
 uVar6 = param_1 & 0xff;
 iVar8 = 4;
 iVar7 = 0;
 puVar4 = &DAT_000008fc;
 do {
  uVar6 = uVar6 & 0xff;
  if (uVar6 < 0x1e) {
   uVar1 = (&DAT_0000c1c0)[uVar6 * 2];
   *puVar4 = (short)uVar6;
   pcVar5 = (char *)(iVar7 + 0x904);
   if (uVar1 == 0) {
    pcVar2 = pcVar5;
    for (iVar3 = 0x17; iVar3 != 0; iVar3 = iVar3 + -1) {
     *pcVar2 = ' ';
     pcVar2 = pcVar2 + 1;
    }
    *(undefined1 *)(iVar7 + 0x90f) = 0x2d;
   }
   else {
    uVar9 = CONCAT13(1,(int3)in_stack_ffffffe0);
    sub_FFF2509E(pcVar5,uVar1,'\x01','\x01',uVar9);
    *(undefined1 *)(iVar7 + 0x90f) = 0x2d;
    sub_FFF2509E((undefined1 *)(iVar7 + 0x910),(&DAT_0000c1c4)[uVar6 * 2],'\x01','\x01',
          CONCAT13(1,(int3)uVar9));
   }
   in_stack_ffffffe0 = 0xfff2c5d5;
   sub_FFF28053(pcVar5,'\x17',' ','\x04');
  }
  else {
   *puVar4 = 0xffff;
  }
  uVar6 = uVar6 + 1;
  puVar4 = puVar4 + 1;
  iVar7 = iVar7 + 0x17;
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 return;
}

/* @@ 0xFFF2C5E3 sub_FFF2C5E3 | 89B | ghidra | callers(2): sub_FFF2C63C, sub_FFF2C64A */
undefined4 sub_FFF2C5E3(int param_1,char param_2)
{
 undefined4 uVar1;
 undefined4 *puVar2;
 int iVar3;
 uVar1 = 0;
 puVar2 = &DAT_0000c2a0;
 if (DAT_0000c2a8 == 0) {
  if (param_2 != '\0') {
   for (iVar3 = 0; iVar3 < (int)(0x1dU - param_1 & 0xff); iVar3 = iVar3 + 1) {
    puVar2[2] = *puVar2;
    puVar2[3] = puVar2[1];
    puVar2 = puVar2 + -2;
   }
   puVar2[2] = 0;
   puVar2[3] = 0;
   sub_FFF3CA7C();
   sub_FFF2C54B((uint)(byte)DAT_00003422);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2C63C sub_FFF2C63C | 14B | ghidra | callers(1): sub_FFF38E3D */
undefined4 sub_FFF2C63C(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF2C5E3((uint)(byte)DAT_00003420,'\0');
 return uVar1;
}

/* @@ 0xFFF2C64A sub_FFF2C64A | 43B | ghidra | callers(1): sub_FFF38E36 */
void sub_FFF2C64A(void)
{
 int iVar1;
 iVar1 = sub_FFF2C5E3((uint)(byte)DAT_00003420,'\x01');
 if ((iVar1 == 0) || (iVar1 = sub_FFF2C498((uint)(byte)DAT_00003420), iVar1 != 0)) {
  return;
 }
 sub_FFF3C0ED(199);
 return;
}

/* @@ 0xFFF2C675 sub_FFF2C675 | 75B | ghidra | callers(0):  */
void sub_FFF2C675(uint param_1)
{
 int iVar1;
 undefined4 *puVar2;
 puVar2 = &DAT_0000c1c0 + (param_1 & 0xff) * 2;
 for (iVar1 = 0; iVar1 < (int)(0x1d - (param_1 & 0xff) & 0xff); iVar1 = iVar1 + 1) {
  *puVar2 = puVar2[2];
  puVar2[1] = puVar2[3];
  puVar2 = puVar2 + 2;
 }
 *puVar2 = 0;
 puVar2[1] = 0;
 sub_FFF3CA7C();
 sub_FFF2C54B((uint)(byte)DAT_00003422);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF2C6C0 sub_FFF2C6C0 | 87B | ghidra | callers(1): sub_FFF38E64 */
void sub_FFF2C6C0(void)
{
 sub_FFF2C675((uint)(byte)DAT_00003420);
 return;
}

/* @@ 0xFFF2C6CC sub_FFF2C6CC | 49B | ghidra | callers(0):  */
undefined4 sub_FFF2C6CC(undefined1 *param_1)
{
 sub_FFF29536('\0');
 sub_FFF3CA7C();
 sub_FFF2B87B(0);
 DAT_00003428 = 0;
 sub_FFF2B8AD('\x01');
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF2C6FD sub_FFF2C6FD | 17B | ghidra | callers(1): sub_FFF38E7A */
void sub_FFF2C6FD(void)
{
 sub_FFF10F6D(0x4d,sub_FFF2C6CC,0,0);
 return;
}

/* @@ 0xFFF2C70E sub_FFF2C70E | 47B | ghidra | callers(4): sub_FFF08DD6, sub_FFF2C73D, sub_FFF2C74E, sub_FFF5450E */
void sub_FFF2C70E(undefined1 *param_1)
{
 undefined1 *puVar1;
 bool bVar2;
 int iVar3;
 sub_FFF35CF7();
 puVar1 = &DAT_0000d17b;
 for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 sub_FFF35D14();
 bVar2 = sub_FFF54E36();
 if (bVar2) {
  sub_FFF54D1B();
  sub_FFF4A2BD();
  sub_FFF4AC54();
 }
 return;
}

/* @@ 0xFFF2C73D sub_FFF2C73D | 13B | ghidra | callers(2): sub_FFF2E657, sub_FFF3467C */
void sub_FFF2C73D(void)
{
 sub_FFF2C70E(&DAT_0000af7c);
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF2C74E sub_FFF2C74E | 197B | ghidra | callers(2): sub_FFF38DCF, sub_FFF38DD8 */
undefined4 sub_FFF2C74E(char param_1)
{
 bool bVar2;
 uint uVar1;
 undefined *puVar3;
 char acStack_14 [4];
 char acStack_10 [4];
 undefined *local_c;
 bVar2 = sub_FFF54E36();
 if ((bVar2) || (bVar2 = sub_FFF54DC9(), !bVar2)) {
  if (param_1 == '\0') {
   return 2;
  }
  sub_FFF10FAE(0x49,'\x01',0);
  return 2;
 }
 if (param_1 == '\0') {
  return 3;
 }
 uVar1 = sub_FFF4875B();
 if (uVar1 == 0x7fffffff) {
  puVar3 = (undefined *)0x7fffffff;
  goto LAB_fff2c7d0;
 }
 bVar2 = (int)uVar1 < 0;
 if (bVar2) {
  uVar1 = -uVar1;
 }
 if (DAT_0000c34e == '\0') {
  puVar3 = sub_FFF4A8FB(uVar1);
  puVar3 = (undefined *)(((uint)(puVar3 + 5) / 10) * 10);
  if (&DAT_000186a0 < puVar3) goto LAB_fff2c7c2;
  puVar3 = sub_FFF4A8A1((uint)puVar3);
 }
 else {
  puVar3 = (undefined *)(((uVar1 + 5) / 10) * 10);
  if ((undefined *)0x50194 < puVar3) {
LAB_fff2c7c2:
   puVar3 = (undefined *)0x7fffffff;
   goto LAB_fff2c7d0;
  }
 }
 if (bVar2) {
  puVar3 = (undefined *)-(int)puVar3;
 }
LAB_fff2c7d0:
 sub_FFF54DF9(acStack_14,'\0');
 sub_FFF54E12(acStack_10,'\0');
 local_c = puVar3;
 sub_FFF2C70E(acStack_14);
 if (puVar3 == (undefined *)0x7fffffff) {
  sub_FFF10FAE(0x4a,'\x01',0);
 }
 return 3;
}

/* @@ 0xFFF2C813 sub_FFF2C813 | 59B | ghidra | callers(1): sub_FFF1FC30 */
uint sub_FFF2C813(uint param_1)
{
 byte bVar2;
 char cVar3;
 uint uVar1;
 if (DAT_0000341e == 0x26) {
  bVar2 = sub_FFF2C84E((uint)(byte)(&DAT_fff85ae0)[(param_1 & 0xff) * 8]);
  uVar1 = (uint)bVar2;
 }
 else {
  if (DAT_0000341e != 0x9e) {
   return 0xff;
  }
  cVar3 = sub_FFF2C904((uint)(byte)(&DAT_fff85b18)[(param_1 & 0xff) * 8]);
  uVar1 = (uint)cVar3;
 }
 return uVar1;
}

/* @@ 0xFFF2C84E sub_FFF2C84E | 33B | ghidra | callers(1): sub_FFF2C813 */
byte sub_FFF2C84E(uint param_1)
{
 byte *pbVar1;
 pbVar1 = &DAT_0000c2da + (param_1 & 0xff);
 *pbVar1 = *pbVar1 ^ 1;
 sub_FFF2BE08((param_1 & 0xff) + 0x26);
 return *pbVar1;
}

/* @@ 0xFFF2C86F sub_FFF2C86F | 39B | ghidra | callers(0):  */
void sub_FFF2C86F(void)
{
 ushort uVar1;
 if (DAT_0000c348 == '\0') {
  sub_FFF3BF6F();
  return;
 }
 if (DAT_0000c348 == '\x01') {
  uVar1 = 0x5d;
 }
 else {
  if (DAT_0000c348 != '\x02') {
   return;
  }
  uVar1 = 0x5e;
 }
 sub_FFF3C0ED(uVar1);
 return;
}

/* @@ 0xFFF2C896 sub_FFF2C896 | 42B | ghidra | callers(0):  */
void sub_FFF2C896(void)
{
 DAT_0000c355 = 0;
 DAT_0000c356 = 1;
 DAT_0000c357 = 0;
 DAT_0000c358 = 0;
 DAT_0000c359 = 0;
 DAT_0000c35a = 0;
 return;
}

/* @@ 0xFFF2C8C0 sub_FFF2C8C0 | 26B | ghidra | callers(4): sub_FFF0911D, sub_FFF2BEA3, sub_FFF2C8DA, sub_FFF2C93B */
char sub_FFF2C8C0(void)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 cVar1 = '\0';
 iVar2 = 6;
 pcVar3 = &DAT_0000c355;
 do {
  if (*pcVar3 != '\0') {
   cVar1 = cVar1 + '\x01';
  }
  pcVar3 = pcVar3 + 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return cVar1;
}

/* @@ 0xFFF2C8DA sub_FFF2C8DA | 84B | ghidra | callers(2): sub_FFF3CD3A, sub_FFF3CD4C */
void sub_FFF2C8DA(void)
{
 char cVar2;
 int iVar1;
 cVar2 = sub_FFF2C8C0();
 if ((cVar2 < '\x01') || ('\x04' < cVar2)) {
  sub_FFF2C896();
  return;
 }
 iVar1 = sub_FFF2BEA3();
 if ((iVar1 == 0) || (DAT_0000c349 != '\x01')) {
  return;
 }
 DAT_0000c349 = 2;
 sub_FFF2BE08(0x92);
 return;
}

/* @@ 0xFFF2C904 sub_FFF2C904 | 55B | ghidra | callers(1): sub_FFF2C813 */
char sub_FFF2C904(uint param_1)
{
 char cVar1;
 byte bVar2;
 cVar1 = sub_FFF2C93B(param_1 & 0xff);
 if (cVar1 == -0x10) {
  bVar2 = 0x54;
 }
 else {
  if (cVar1 != -0xf) {
   sub_FFF2BE08((param_1 & 0xff) + 0x9e);
   return cVar1;
  }
  bVar2 = 0x55;
 }
 sub_FFF10FAE(bVar2,'\x01',0);
 return cVar1;
}

/* @@ 0xFFF2C93B sub_FFF2C93B | 60B | ghidra | callers(1): sub_FFF2C904 */
undefined1 sub_FFF2C93B(uint param_1)
{
 byte bVar1;
 char cVar2;
 undefined1 uVar3;
 cVar2 = sub_FFF2C8C0();
 bVar1 = (&DAT_0000c355)[param_1 & 0xff];
 if ((cVar2 < '\x02') && (bVar1 != 0)) {
  uVar3 = 0xf0;
 }
 else if ((cVar2 < '\x04') || (uVar3 = 0xf1, bVar1 != 0)) {
  (&DAT_0000c355)[param_1 & 0xff] = bVar1 ^ 1;
  uVar3 = bVar1 == 0;
 }
 return uVar3;
}

/* @@ 0xFFF2C977 sub_FFF2C977 | 54B | ghidra | callers(1): sub_FFF38D0B */
void sub_FFF2C977(byte param_1)
{
 sub_FFF2B808();
 DAT_0000341e = param_1 + 0xa8;
 DAT_0000b154 = *(undefined2 *)(&DAT_0000c3ab + (uint)param_1 * 2);
 DAT_0000b152 = param_1;
 sub_FFF3C0ED(0x26);
 return;
}

/* @@ 0xFFF2C9AD sub_FFF2C9AD | 64B | ghidra | callers(1): sub_FFF38D31 */
void sub_FFF2C9AD(byte param_1)
{
 char cVar1;
 DAT_0000341e = DAT_0000b152 + 0xac;
 DAT_0000b153 = param_1;
 cVar1 = sub_FFF4B21E((char *)&DAT_0000b154);
 if ((uint)param_1 == (int)cVar1) {
  _DAT_0000b156 = DAT_0000b154;
 }
 else {
  sub_FFF4B230(&DAT_0000b156,param_1);
 }
 sub_FFF3C0ED(0x26);
 return;
}

/* @@ 0xFFF2C9ED sub_FFF2C9ED | 18B | ghidra | callers(1): sub_FFF2C9FF */
void sub_FFF2C9ED(char *param_1)
{
 char cVar1;
 cVar1 = sub_FFF4B21E(param_1);
 sub_FFF4B230(param_1,cVar1);
 return;
}

/* @@ 0xFFF2C9FF sub_FFF2C9FF | 31B | ghidra | callers(2): sub_FFF1FA91, sub_FFF2BEFF */
void sub_FFF2C9FF(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF4B21E((char *)&DAT_0000b154);
 if ((param_1 & 0xff) != (int)cVar1) {
  sub_FFF2C9ED((char *)&DAT_0000b154);
 }
 return;
}

/* @@ 0xFFF2CA1E sub_FFF2CA1E | 27B | ghidra | callers(2): sub_FFF1FBD2, sub_FFF1FC03 */
undefined4 sub_FFF2CA1E(void)
{
 DAT_0000341e = DAT_0000b152 + 0xa8;
 sub_FFF3BF6F();
 return 4;
}

/* @@ 0xFFF2CA39 sub_FFF2CA39 | 123B | ghidra | callers(1): sub_FFF2C2D2 */
bool sub_FFF2CA39(uint param_1,char param_2,uint param_3)
{
 uint uVar1;
 byte bVar2;
 char cVar3;
 uint uVar4;
 char cVar6;
 uint uVar5;
 char *pcVar7;
 uVar1 = param_1 & 0xff;
 pcVar7 = &DAT_0000b156 + uVar1;
 bVar2 = (&DAT_fff85b48)[uVar1 * 8];
 uVar4 = 0;
 do {
  if (*pcVar7 == (&PTR_a0123456789abcd_fff85b4c)[uVar1 * 2][uVar4]) {
   uVar5 = uVar4;
   break;
  }
  uVar4 = uVar4 + 1 & 0xff;
  uVar5 = 0;
 } while (uVar4 < (byte)(&DAT_fff85b48)[uVar1 * 8]);
 for (; param_2 != '\0'; param_2 = param_2 + -1) {
  cVar6 = sub_FFF1AD69((byte)uVar5,0,bVar2 - 1,param_3 & 0xff);
  uVar5 = (uint)cVar6;
 }
 cVar3 = (&PTR_a0123456789abcd_fff85b4c)[uVar1 * 2][uVar5 & 0xff];
 cVar6 = *pcVar7;
 if (cVar3 != cVar6) {
  *pcVar7 = cVar3;
  sub_FFF28759('\0');
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return cVar3 != cVar6;
}

/* @@ 0xFFF2CAB4 sub_FFF2CAB4 | 27B | ghidra | callers(1): sub_FFF2C44B */
void sub_FFF2CAB4(uint param_1)
{
 *(undefined2 *)(&DAT_0000c3ab + (param_1 & 0xff) * 2) = _DAT_0000b156;
 sub_FFF2BE08(0xa7);
 return;
}

/* @@ 0xFFF2CACF sub_FFF2CACF | 177B | ghidra | callers(1): sub_FFF2C2D2 */
bool sub_FFF2CACF(ushort *param_1,uint param_2,undefined4 param_3,uint param_4)
{
 uint uVar1;
 ushort uVar2;
 byte bVar3;
 byte *pbVar4;
 char cVar5;
 ushort local_24 [2];
 byte local_20 [4];
 byte local_1c [4];
 local_24[0] = CONCAT11((char)(*param_1 >> 8),(char)*param_1);
 uVar1 = param_2 & 0xff;
 if (DAT_0000c34d == '\0') {
  bVar3 = 99;
  if (uVar1 == 0) {
   bVar3 = 0x3b;
  }
  sub_FFF56456(local_1c,local_24,'\0');
  bVar3 = sub_FFF1AD69(local_1c[uVar1],0,bVar3,param_4 & 0xff);
  local_1c[uVar1] = bVar3;
  if ((local_1c[0] == 0) && (local_1c[1] < 8)) {
   local_1c[1] = 8;
  }
  pbVar4 = local_1c;
  cVar5 = '\0';
 }
 else {
  sub_FFF56456(local_20,local_24,'\x02');
  bVar3 = sub_FFF1AD69(local_20[uVar1],0,0x3b,param_4 & 0xff);
  local_20[uVar1] = bVar3;
  if ((local_20[0] == 0) && (local_20[1] < 5)) {
   local_20[1] = 5;
  }
  pbVar4 = local_20;
  cVar5 = '\x02';
 }
 sub_FFF5640D((byte *)local_24,pbVar4,cVar5);
 uVar2 = *param_1;
 if ((int)(short)local_24[0] != (uint)uVar2) {
  *param_1 = local_24[0];
 }
 return (int)(short)local_24[0] != (uint)uVar2;
}

/* @@ 0xFFF2CB80 sub_FFF2CB80 | 49B | ghidra | callers(1): sub_FFF2BC7E */
uint sub_FFF2CB80(short param_1)
{
 uint uVar1;
 byte *pbVar2;
 int iVar3;
 sub_FFF395DA(&DAT_0000b152);
 iVar3 = 7;
 pbVar2 = &DAT_0000b152;
 do {
  uVar1 = sub_FFF1A958((uint)*pbVar2);
  *pbVar2 = (byte)uVar1;
  iVar3 = iVar3 + -1;
  pbVar2 = pbVar2 + 1;
 } while (iVar3 != 0);
 if (param_1 == 0x7e) {
  DAT_0000b158 = 0;
  return uVar1;
 }
 return uVar1;
}

/* @@ 0xFFF2CBB1 sub_FFF2CBB1 | 21B | ghidra | callers(1): sub_FFF2C2D2 */
bool sub_FFF2CBB1(char param_1,uint param_2,char param_3)
{
 bool bVar1;
 bVar1 = sub_FFF2CCBC(&DAT_0000b152,param_3,param_2 & 0xff,param_1);
 return bVar1;
}

/* @@ 0xFFF2CBC6 sub_FFF2CBC6 | 28B | ghidra | callers(1): sub_FFF2C2D2 */
bool sub_FFF2CBC6(char param_1,uint param_2,char param_3)
{
 bool bVar1;
 uint3 in_stack_fffffffd;
 bVar1 = sub_FFF2CD5F(&DAT_0000b156,param_3,param_2 & 0xff,param_1,(uint)in_stack_fffffffd);
 return bVar1;
}

/* @@ 0xFFF2CBE2 sub_FFF2CBE2 | 76B | ghidra | callers(2): sub_FFF0911D, sub_FFF2C44B */
void sub_FFF2CBE2(short param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 char acStack_10 [8];
 sub_FFF395DA(acStack_10);
 if (param_1 == 0x7b) {
  uVar1 = 0;
  uVar2 = 4;
 }
 else {
  uVar1 = 4;
  uVar2 = 7;
 }
 for (; uVar1 = uVar1 & 0xff, uVar1 < uVar2; uVar1 = uVar1 + 1) {
  acStack_10[uVar1] = (*(byte *)(param_2 + uVar1) / 10) * '\x10' + *(byte *)(param_2 + uVar1) % 10
  ;
 }
 sub_FFF39626(acStack_10,'\0');
 return;
}

/* @@ 0xFFF2CC2E sub_FFF2CC2E | 13B | ghidra | callers(1): sub_FFF2CCBC */
int sub_FFF2CC2E(byte param_1,uint param_2)
{
 char cVar1;
 cVar1 = sub_FFF1AD69(param_1,0,99,param_2 & 0xff);
 return (int)cVar1;
}

/* @@ 0xFFF2CC3B sub_FFF2CC3B | 12B | ghidra | callers(1): sub_FFF2CCBC */
int sub_FFF2CC3B(byte param_1,uint param_2)
{
 char cVar1;
 cVar1 = sub_FFF1AD69(param_1,1,0xc,param_2 & 0xff);
 return (int)cVar1;
}

/* @@ 0xFFF2CC47 sub_FFF2CC47 | 91B | ghidra | callers(1): sub_FFF2CCBC */
int sub_FFF2CC47(uint param_1,char param_2,byte param_3,uint param_4)
{
 uint uVar1;
 char cVar2;
 byte bVar3;
 int iVar4;
 if (param_2 == '\x02') {
  cVar2 = sub_FFF1AD69(param_3,1,0x1d,param_4 & 0xff);
  iVar4 = (int)cVar2;
  if ((iVar4 == 0x1d) &&
   (uVar1 = sub_FFF1B4E3((param_1 & 0xff) + 2000,2,0x1d), (uVar1 & 0xff) == 0)) {
   iVar4 = 0x1c;
  }
 }
 else {
  if ((((param_2 == '\x04') || (param_2 == '\x06')) || (param_2 == '\t')) || (param_2 == '\v')) {
   bVar3 = 0x1e;
  }
  else {
   bVar3 = 0x1f;
  }
  cVar2 = sub_FFF1AD69(param_3,1,bVar3,param_4 & 0xff);
  iVar4 = (int)cVar2;
 }
 return iVar4;
}

/* @@ 0xFFF2CCA2 sub_FFF2CCA2 | 13B | ghidra | callers(1): sub_FFF2CD5F */
int sub_FFF2CCA2(byte param_1,uint param_2)
{
 char cVar1;
 cVar1 = sub_FFF1AD69(param_1,0,0x17,param_2 & 0xff);
 return (int)cVar1;
}

/* @@ 0xFFF2CCAF sub_FFF2CCAF | 13B | ghidra | callers(1): sub_FFF2CD5F */
int sub_FFF2CCAF(byte param_1,uint param_2)
{
 char cVar1;
 cVar1 = sub_FFF1AD69(param_1,0,0x3b,param_2 & 0xff);
 return (int)cVar1;
}

/* @@ 0xFFF2CCBC sub_FFF2CCBC | 163B | ghidra | callers(2): sub_FFF2CBB1, sub_FFF554C7 */
bool sub_FFF2CCBC(byte *param_1,char param_2,uint param_3,char param_4)
{
 byte *pbVar1;
 uint uVar2;
 byte *pbVar3;
 int iVar4;
 byte abStack_1c [4];
 pbVar1 = abStack_1c;
 uVar2 = param_3 & 0xff;
 pbVar3 = param_1;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar1 = *pbVar3;
  pbVar1 = pbVar1 + 1;
  pbVar3 = pbVar3 + 1;
 }
 pbVar3 = param_1 + 1;
 do {
  if (param_4 == '\0') {
   iVar4 = sub_FFF2CC2E(*param_1,uVar2);
   *param_1 = (byte)iVar4;
  }
  else if (param_4 == '\x01') {
   iVar4 = sub_FFF2CC3B(*pbVar3,uVar2);
   *pbVar3 = (byte)iVar4;
  }
  else {
   iVar4 = sub_FFF2CC47((uint)*param_1,*pbVar3,param_1[2],uVar2);
   param_1[2] = (byte)iVar4;
  }
  param_2 = param_2 + -1;
 } while (param_2 != '\0');
 uVar2 = sub_FFF1B4E3(*param_1 + 2000,(uint)param_1[1],(uint)param_1[2]);
 param_1[3] = (byte)uVar2;
 if ((uVar2 & 0xff) == 0) {
  iVar4 = sub_FFF2CC47((uint)*param_1,param_1[1],param_1[2],0);
  param_1[2] = (byte)iVar4;
  uVar2 = sub_FFF2CC47((uint)*param_1,param_1[1],(byte)iVar4,1);
  param_1[2] = (byte)uVar2;
  iVar4 = sub_FFF1B4E3(*param_1 + 2000,(uint)param_1[1],uVar2);
  param_1[3] = (byte)iVar4;
 }
 iVar4 = sub_FFF7B5FB((char *)abStack_1c,(char *)param_1,3);
 return iVar4 != 0;
}

/* @@ 0xFFF2CD5F sub_FFF2CD5F | 100B | ghidra | callers(2): sub_FFF2CBC6, sub_FFF555B3 */
bool sub_FFF2CD5F(byte *param_1,char param_2,uint param_3,char param_4,undefined4 param_5)
{
 uint uVar1;
 byte *pbVar2;
 byte *pbVar3;
 int iVar4;
 byte abStack_1c [4];
 pbVar2 = abStack_1c;
 uVar1 = param_3 & 0xff;
 pbVar3 = param_1;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = *pbVar3;
  pbVar2 = pbVar2 + 1;
  pbVar3 = pbVar3 + 1;
 }
 do {
  if (param_4 == '\0') {
   iVar4 = sub_FFF2CCA2(*param_1,uVar1);
   *param_1 = (byte)iVar4;
  }
  else if (param_4 == '\x01') {
   iVar4 = sub_FFF2CCAF(param_1[1],uVar1);
   param_1[1] = (byte)iVar4;
  }
  else {
   iVar4 = sub_FFF2CCAF(param_1[2],uVar1);
   param_1[2] = (byte)iVar4;
  }
  param_2 = param_2 + -1;
 } while (param_2 != '\0');
 if (param_5._0_1_ == '\0') {
  param_1[2] = 0;
 }
 iVar4 = sub_FFF7B5FB((char *)abStack_1c,(char *)param_1,3);
 return iVar4 != 0;
}

/* @@ 0xFFF2CDC3 sub_FFF2CDC3 | 45B | ghidra | callers(0):  */
void sub_FFF2CDC3(void)
{
 char cVar1;
 if (DAT_0000c0d9 == 0x29) {
  cVar1 = sub_FFF2B194();
  DAT_00003428 = cVar1 + -1;
  DAT_0000342a = 0x6c;
  sub_FFF2B8AD('\x01');
  sub_FFF2B808();
  return;
 }
 return;
}

/* @@ 0xFFF2CDF0 sub_FFF2CDF0 | 52B | ghidra | callers(2): sub_FFF1F9CC, sub_FFF38C30 */
undefined4 sub_FFF2CDF0(int param_1)
{
 uint uVar1;
 int iVar2;
 undefined4 uVar3;
 uVar3 = 1;
 if (DAT_0000c0d9 == 0x29) {
  uVar1 = param_1 + 1U & 0xff;
  iVar2 = sub_FFF2AB29(uVar1,2,'\x01');
  if (iVar2 == 0) {
   sub_FFF2AB29(uVar1,2,'\0');
   uVar3 = 0;
  }
 }
 return uVar3;
}

/* @@ 0xFFF2CE24 sub_FFF2CE24 | 48B | ghidra | callers(2): sub_FFF0FE5C, sub_FFF2048A */
bool sub_FFF2CE24(uint param_1)
{
 uint uVar1;
 byte bVar2;
 uVar1 = (uint)DAT_0000c0fd;
 bVar2 = sub_FFF1AD69(DAT_0000c0fd,0,3,param_1 & 0xff);
 if (uVar1 != (int)(char)bVar2) {
  DAT_0000c0fd = bVar2;
  sub_FFF30DE9();
 }
 return uVar1 != (int)(char)bVar2;
}

/* @@ 0xFFF2CE54 sub_FFF2CE54 | 303B | ghidra | callers(2): sub_FFF390F8, sub_FFF39101 */
int sub_FFF2CE54(char param_1)
{
 bool bVar1;
 bool bVar4;
 int iVar2;
 undefined1 *puVar3;
 undefined1 *puVar5;
 int iVar6;
 byte *pbVar7;
 byte *pbVar8;
 undefined4 in_stack_ffffffc8;
 undefined2 uVar9;
 byte local_34;
 undefined1 local_33;
 undefined1 local_32;
 byte local_30;
 undefined1 local_2f;
 undefined1 local_2e;
 undefined1 auStack_2c [16];
 undefined1 local_1c;
 undefined1 local_1b;
 byte local_1a;
 byte local_18;
 undefined1 local_17;
 undefined1 local_16;
 pbVar8 = (byte *)0x0;
 iVar6 = 1;
 pbVar7 = (byte *)0x0;
 bVar1 = false;
 if (DAT_0000c0fd != '\0') {
  if (DAT_0000c0fd == '\x01') {
   in_stack_ffffffc8 = 0xfff2cf04;
   iVar2 = sub_FFF48A0F();
   if ((iVar2 != 0) && (iVar6 = 0, param_1 != '\0')) {
    puVar3 = auStack_2c;
    pbVar8 = &DAT_00000baa;
    pbVar7 = &DAT_00000bb3;
    bVar1 = true;
    for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar3 = 0x20;
     puVar3 = puVar3 + 1;
    }
    puVar3 = auStack_2c;
    puVar5 = &DAT_00000ba1;
    for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar3 = *puVar5;
     puVar3 = puVar3 + 1;
     puVar5 = puVar5 + 1;
    }
   }
  }
  goto LAB_fff2cf34;
 }
 in_stack_ffffffc8 = 0xfff2ce7b;
 bVar4 = sub_FFF54DC9();
 if ((!bVar4) || (iVar6 = 0, param_1 == '\0')) goto LAB_fff2cf34;
 in_stack_ffffffc8 = 0xfff2ce93;
 iVar2 = sub_FFF1AE70(&DAT_00000b14,6);
 pbVar8 = &DAT_00000b34;
 pbVar7 = &DAT_00000b3d;
 if (iVar2 == 0) {
LAB_fff2cef1:
  bVar1 = true;
 }
 else {
  in_stack_ffffffc8 = 0xfff2ceaf;
  iVar2 = sub_FFF1AE70(&DAT_00000b1a,6);
  if (iVar2 == 0) goto LAB_fff2cef1;
  sub_FFF1AEBA(&local_34,&DAT_00000b14,6);
  uVar9 = 0xced0;
  sub_FFF1AEBA(&local_30,&DAT_00000b1a,6);
  in_stack_ffffffc8 = CONCAT22(DAT_0000c338 * 5,uVar9);
  sub_FFF5CBFC(&local_34,&local_30,&local_34,&local_30,in_stack_ffffffc8);
 }
 puVar3 = auStack_2c;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
LAB_fff2cf34:
 if ((param_1 != '\0') && (bVar1)) {
  in_stack_ffffffc8 = 0xfff2cf43;
  sub_FFF395DA(&local_1c);
  local_34 = local_1a;
  local_33 = local_1b;
  local_32 = local_1c;
  local_30 = local_18;
  local_2f = local_17;
  local_2e = local_16;
 }
 if (iVar6 == 0) {
  iVar6 = sub_FFF55150(param_1,auStack_2c,pbVar8,pbVar7,&local_34,&local_30,
            CONCAT13(1,(int3)in_stack_ffffffc8));
 }
 return iVar6;
}

/* @@ 0xFFF2CF83 sub_FFF2CF83 | 151B | ghidra | callers(2): sub_FFF2D041, sub_FFF38DB3 | strings: API710,DSTAR* */
void sub_FFF2CF83(uint param_1)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 char *pcVar4;
 uint uVar5;
 int iVar6;
 undefined4 *puVar7;
 iVar6 = (param_1 & 0xff) * 0x24;
 puVar7 = (undefined4 *)(&DAT_fff85b58 + iVar6);
 cVar1 = (&DAT_fff85b5d)[iVar6];
 if (cVar1 == '\x01') {
  puVar2 = (undefined1 *)*puVar7;
  for (uVar5 = (uint)(byte)(&DAT_fff85b5c)[iVar6]; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
 }
 else if (cVar1 == '\x02') {
  puVar2 = (undefined1 *)*puVar7;
  for (uVar5 = (uint)(byte)(&DAT_fff85b5c)[iVar6]; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  pcVar3 = "API710,DSTAR*";
  iVar6 = -1;
  pcVar4 = (char *)*puVar7;
  do {
   if (iVar6 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   iVar6 = iVar6 + -1;
  } while (cVar1 != '\0');
  pcVar3 = "API710,DSTAR*";
  for (iVar6 = -2 - iVar6; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar4 = *pcVar3;
   pcVar4 = pcVar4 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 else if (cVar1 == '\x03') {
  sub_FFF3E934();
  sub_FFF3EA12();
  uVar5 = sub_FFF3F4D5(DAT_0000d5c1);
  DAT_0000d5cb = sub_FFF29C03(uVar5);
 }
 else if (cVar1 == '\x04') {
  *(undefined1 *)*puVar7 = 0;
 }
 else if (cVar1 == '\x05') {
  *(undefined2 *)*puVar7 = 0;
 }
 else if (cVar1 == '\x06') {
  *(undefined4 *)*puVar7 = 0;
 }
 return;
}

/* @@ 0xFFF2D01A sub_FFF2D01A | 29B | ghidra | callers(5): sub_FFF08046, sub_FFF08DD6, sub_FFF2D037, sub_FFF2E41D, sub_FFF38DB3 */
uint sub_FFF2D01A(byte param_1)
{
 uint uVar1;
 uVar1 = (uint)param_1;
 if (*(code **)(&DAT_fff85b78 + uVar1 * 0x24) != (code *)0x0) {
  uVar1 = (**(code **)(&DAT_fff85b78 + uVar1 * 0x24))();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return uVar1;
}

/* @@ 0xFFF2D037 sub_FFF2D037 | 10B | ghidra | callers(10): sub_FFF2D0AE, sub_FFF2D10F, sub_FFF2D1AC, sub_FFF2D3E7, sub_FFF2D46A */
void sub_FFF2D037(void)
{
 sub_FFF2D01A(DAT_0000b152);
 return;
}

/* @@ 0xFFF2D041 sub_FFF2D041 | 30B | ghidra | callers(1): sub_FFF2B412 */
void sub_FFF2D041(char param_1)
{
 uint uVar1;
 uVar1 = 0;
 do {
  if ((param_1 == '\0') || (uVar1 != 0x10)) {
   sub_FFF2CF83(uVar1);
  }
  uVar1 = uVar1 + 1;
 } while ((int)uVar1 < 0x11);
 return;
}

/* @@ 0xFFF2D05F sub_FFF2D05F | 37B | ghidra | callers(0):  */
void sub_FFF2D05F(byte param_1,undefined1 param_2)
{
 if ((param_1 == 0) ||
  (DAT_0000b152 = param_1, DAT_0000b153 = param_2,
  *(code **)(&DAT_fff85b68 + (uint)param_1 * 0x24) == (code *)0x0)) {
  return;
 }
 (**(code **)(&DAT_fff85b68 + (uint)param_1 * 0x24))();
 return;
}

/* @@ 0xFFF2D084 sub_FFF2D084 | 42B | ghidra | callers(0):  */
void sub_FFF2D084(void)
{
 int iVar1;
 undefined3 in_stack_fffffff9;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 sub_FFF15617((&DAT_fff85b64)[iVar1],DAT_0000b153,*(char **)(&DAT_fff85b60 + iVar1),
       (&DAT_fff85b5c)[iVar1],CONCAT13((&DAT_fff85b65)[iVar1],in_stack_fffffff9),
       *(undefined4 *)(&DAT_fff85b6c + iVar1));
 return;
}

/* @@ 0xFFF2D0AE sub_FFF2D0AE | 97B | ghidra | callers(0):  */
undefined4 sub_FFF2D0AE(char *param_1,undefined1 *param_2)
{
 char *pcVar1;
 int iVar2;
 uint uVar3;
 int iVar4;
 uVar3 = (uint)DAT_0000b152;
 iVar4 = uVar3 * 0x24;
 if (uVar3 == 5) {
  pcVar1 = sub_FFF17B85((uint)DAT_0000b153);
 }
 else if (uVar3 == 6) {
  pcVar1 = &DAT_0000d18e + (DAT_0000b153 - 1) * 0x46;
 }
 else {
  pcVar1 = *(char **)(&DAT_fff85b58 + iVar4);
 }
 iVar2 = sub_FFF7B5FB(param_1,pcVar1,(uint)(byte)(&DAT_fff85b5c)[iVar4]);
 if (iVar2 != 0) {
  for (uVar3 = (uint)(byte)(&DAT_fff85b5c)[iVar4]; uVar3 != 0; uVar3 = uVar3 - 1) {
   *pcVar1 = *param_1;
   pcVar1 = pcVar1 + 1;
   param_1 = param_1 + 1;
  }
  sub_FFF2D037();
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF2D10F sub_FFF2D10F | 47B | ghidra | callers(0):  */
undefined4 sub_FFF2D10F(char *param_1,undefined1 *param_2)
{
 int iVar1;
 char *pcVar2;
 iVar1 = sub_FFF7B5FB(param_1,&DAT_0000c35b,0x14);
 if (iVar1 != 0) {
  pcVar2 = &DAT_0000c35b;
  for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
  sub_FFF2D037();
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF2D13E sub_FFF2D13E | 70B | ghidra | callers(0):  */
void sub_FFF2D13E(void)
{
 uint uVar1;
 int iVar2;
 undefined4 in_stack_fffffff4;
 uVar1 = (uint)DAT_0000d40a;
 iVar2 = (uint)DAT_0000b152 * 0x24;
 DAT_0000b154._0_1_ = DAT_0000d40a;
 if (99 < DAT_0000b153) {
  uVar1 = 0;
  DAT_0000b154._0_1_ = 0;
 }
 sub_FFF2B094(uVar1,DAT_0000b153);
 sub_FFF15617((&DAT_fff85b64)[iVar2],0,*(char **)(&DAT_fff85b60 + iVar2),(&DAT_fff85b5c)[iVar2],
       CONCAT13((&DAT_fff85b65)[iVar2],(int3)in_stack_fffffff4),
       *(undefined4 *)(&DAT_fff85b6c + iVar2));
 return;
}

/* @@ 0xFFF2D184 sub_FFF2D184 | 40B | ghidra | callers(1): sub_FFF0894A */
undefined4 sub_FFF2D184(char param_1,char param_2)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c0d9 == 0xcb) && (param_1 == DAT_0000b154._0_1_)) && (param_2 == DAT_0000b153)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2D1AC sub_FFF2D1AC | 107B | ghidra | callers(0):  */
undefined4 sub_FFF2D1AC(char *param_1,undefined1 *param_2)
{
 uint uVar1;
 uint uVar2;
 byte bVar3;
 int iVar4;
 char *pcVar5;
 bool bVar6;
 bool bVar7;
 undefined4 uVar8;
 bVar3 = DAT_0000b153;
 uVar1 = (uint)DAT_0000b154._0_1_;
 uVar2 = (uint)DAT_0000b153;
 sub_FFF2B094(uVar1,DAT_0000b153);
 iVar4 = sub_FFF7B5FB(&DAT_0000d596,param_1,0x10);
 if (iVar4 != 0) {
  pcVar5 = &DAT_0000d596;
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar5 = *param_1;
   pcVar5 = pcVar5 + 1;
   param_1 = param_1 + 1;
  }
  bVar6 = sub_FFF2AF36(uVar1,uVar2);
  uVar8 = 0xfff2d1f6;
  bVar7 = sub_FFF2AF64(uVar1,uVar2);
  sub_FFF2AE7B(uVar1,bVar3,&DAT_0000d54d,(uint)bVar6,CONCAT13(bVar7,(int3)uVar8));
  sub_FFF2D037();
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF2D217 sub_FFF2D217 | 76B | ghidra | callers(0):  */
void sub_FFF2D217(void)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 char cVar4;
 undefined4 in_stack_fffffff0;
 iVar3 = (uint)DAT_0000b152 * 0x24;
 if ((DAT_0000a859 == 0) || (cVar4 = '\0', DAT_0000a859 == DAT_0000b153)) {
  cVar4 = '\x01';
 }
 cVar1 = DAT_0000b153 - 1;
 pcVar2 = sub_FFF17B85((uint)DAT_0000b153);
 sub_FFF15617((&DAT_fff85b64)[iVar3],cVar4 + cVar1 * '\x02',pcVar2,(&DAT_fff85b5c)[iVar3],
       CONCAT13((&DAT_fff85b65)[iVar3],(int3)in_stack_fffffff0),
       *(undefined4 *)(&DAT_fff85b6c + iVar3));
 return;
}

/* @@ 0xFFF2D263 sub_FFF2D263 | 12B | ghidra | callers(0):  */
void sub_FFF2D263(void)
{
 sub_FFF17AE8((uint)DAT_0000b153);
 return;
}

/* @@ 0xFFF2D26F sub_FFF2D26F | 32B | ghidra | callers(1): sub_FFF2E41D */
undefined4 sub_FFF2D26F(void)
{
 undefined1 *puVar1;
 undefined4 uVar2;
 int iVar3;
 puVar1 = sub_FFF17B85((uint)DAT_0000c10b);
 for (iVar3 = 0x46; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 uVar2 = sub_FFF17AE8((uint)DAT_0000c10b);
 return uVar2;
}

/* @@ 0xFFF2D28F sub_FFF2D28F | 59B | ghidra | callers(0):  */
void sub_FFF2D28F(void)
{
 int iVar1;
 undefined3 in_stack_fffffff9;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 sub_FFF15617((&DAT_fff85b64)[iVar1],(char)(DAT_0000b153 - 1),
       &DAT_0000d18e + (DAT_0000b153 - 1) * 0x46,(&DAT_fff85b5c)[iVar1],
       CONCAT13((&DAT_fff85b65)[iVar1],in_stack_fffffff9),
       *(undefined4 *)(&DAT_fff85b6c + iVar1));
 return;
}

/* @@ 0xFFF2D2CA sub_FFF2D2CA | 37B | ghidra | callers(1): sub_FFF2E41D */
undefined1 * sub_FFF2D2CA(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000d18e + (((DAT_0000c10f & 0x3f) >> 2) - 1) * 0x46;
 for (iVar2 = 0x46; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 return puVar1;
}

/* @@ 0xFFF2D2EF sub_FFF2D2EF | 95B | ghidra | callers(0):  */
void sub_FFF2D2EF(void)
{
 char *pcVar1;
 char *pcVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 undefined3 in_stack_ffffffe1;
 char acStack_18 [16];
 pcVar1 = acStack_18;
 pcVar2 = acStack_18;
 iVar5 = (uint)DAT_0000b152 * 0x24;
 if ((&DAT_000017a8)[(uint)DAT_0000b153 * 0x18] == '\x01') {
  puVar3 = &DAT_000017a9 + (uint)DAT_0000b153 * 0x18;
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar1 = *puVar3;
   pcVar1 = pcVar1 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 else {
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = 0x20;
   pcVar2 = pcVar2 + 1;
  }
 }
 sub_FFF15617((&DAT_fff85b64)[iVar5],DAT_0000b153,acStack_18,0x10,
       CONCAT13((&DAT_fff85b65)[iVar5],in_stack_ffffffe1),
       *(undefined4 *)(&DAT_fff85b6c + iVar5));
 return;
}

/* @@ 0xFFF2D34E sub_FFF2D34E | 53B | ghidra | callers(0):  */
undefined4 sub_FFF2D34E(char *param_1,undefined1 *param_2)
{
 byte bVar2;
 int iVar1;
 bVar2 = sub_FFF15698();
 iVar1 = sub_FFF7B5FB(&DAT_000017a9 + (uint)bVar2 * 0x18,param_1,0x10);
 if (iVar1 != 0) {
  sub_FFF686A4(bVar2,param_1);
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF2D383 sub_FFF2D383 | 45B | ghidra | callers(0):  */
void sub_FFF2D383(void)
{
 int iVar1;
 undefined3 in_stack_fffffff9;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 sub_FFF15617((&DAT_fff85b64)[iVar1],0,&DAT_00011c59,0xf,
       CONCAT13((&DAT_fff85b65)[iVar1],in_stack_fffffff9),
       *(undefined4 *)(&DAT_fff85b6c + iVar1));
 return;
}

/* @@ 0xFFF2D3B0 sub_FFF2D3B0 | 55B | ghidra | callers(0):  */
void sub_FFF2D3B0(void)
{
 int iVar1;
 undefined3 in_stack_fffffff9;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 sub_FFF15617((&DAT_fff85b64)[iVar1],DAT_0000b153,&DAT_0000bf37 + (uint)DAT_0000b153 * 0x18,
       (&DAT_fff85b5c)[iVar1],CONCAT13((&DAT_fff85b65)[iVar1],in_stack_fffffff9),
       *(undefined4 *)(&DAT_fff85b6c + iVar1));
 return;
}

/* @@ 0xFFF2D3E7 sub_FFF2D3E7 | 83B | ghidra | callers(0):  */
undefined4 sub_FFF2D3E7(char *param_1,undefined1 *param_2)
{
 uint uVar1;
 int iVar2;
 char *pcVar3;
 uVar1 = (uint)DAT_0000b153;
 iVar2 = sub_FFF7B5FB(&DAT_0000bf37 + uVar1 * 0x18,param_1,0x18);
 if (iVar2 != 0) {
  pcVar3 = &DAT_0000bf37 + uVar1 * 0x18;
  for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = *param_1;
   pcVar3 = pcVar3 + 1;
   param_1 = param_1 + 1;
  }
  sub_FFF28053(&DAT_0000bf37 + uVar1 * 0x18,'\x18',' ',-1);
  sub_FFF2D037();
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF2D43A sub_FFF2D43A | 48B | ghidra | callers(0):  */
void sub_FFF2D43A(void)
{
 int iVar1;
 undefined3 in_stack_fffffff9;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 sub_FFF15617((&DAT_fff85b64)[iVar1],0x10,&DAT_0000c0b7,(&DAT_fff85b5c)[iVar1],
       CONCAT13((&DAT_fff85b65)[iVar1],in_stack_fffffff9),
       *(undefined4 *)(&DAT_fff85b6c + iVar1));
 return;
}

/* @@ 0xFFF2D46A sub_FFF2D46A | 114B | ghidra | callers(0):  */
undefined4 sub_FFF2D46A(char *param_1,undefined1 *param_2)
{
 int iVar1;
 char *pcVar2;
 char cVar3;
 bool bVar4;
 iVar1 = sub_FFF7B5FB(&DAT_0000c0b7,param_1,0x18);
 if (iVar1 != 0) {
  pcVar2 = &DAT_0000c0b7;
  for (iVar1 = 0x18; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
  sub_FFF28053(&DAT_0000c0b7,'\x18',' ',-1);
  sub_FFF2D037();
 }
 DAT_0000c10c = 0x11;
 if ((DAT_0000c2c0 == '\0') && (cVar3 = sub_FFF435AA(), cVar3 == '\0')) {
  bVar4 = sub_FFF13F93('\0');
  if (!bVar4) {
   *param_2 = 2;
   return 0;
  }
  *param_2 = 1;
 }
 else {
  *param_2 = 2;
 }
 return 1;
}

/* @@ 0xFFF2D4DC sub_FFF2D4DC | 29B | ghidra | callers(1): sub_FFF2E41D */
undefined1 * sub_FFF2D4DC(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000bf37 + (uint)DAT_0000c10d * 0x18;
 for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return puVar1;
}

