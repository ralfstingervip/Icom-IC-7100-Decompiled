/* @@ 0xFFF3BE33 sub_FFF3BE33 | 57B | ghidra | callers(2): sub_FFF21A70, sub_FFF4184B */
undefined4 sub_FFF3BE33(short param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((((param_1 == 0x4f) || (param_1 == 0x50)) || (param_1 == 0x51)) ||
   ((param_1 == 0x52 || (param_1 == 0x53)))) ||
  ((param_1 == 0x26 && ((0x44 < DAT_0000341e && (DAT_0000341e < 0x53)))))) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF3BE6C sub_FFF3BE6C | 21B | ghidra | callers(1): sub_FFF4184B */
undefined4 sub_FFF3BE6C(short param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_1 == 0xc5) && ((DAT_0000d3be & 0x40) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3BE81 sub_FFF3BE81 | 52B | ghidra | callers(1): sub_FFF21A70 */
undefined4 sub_FFF3BE81(short param_1)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (((param_1 == 0x8d) || (param_1 == 0xc5)) && ((DAT_0000d3be & 0x40) != 0)) {
  uVar2 = 1;
 }
 iVar1 = sub_FFF3C334(0x83);
 if ((iVar1 != 0) && ((DAT_0000d3be & 0x40) != 0)) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3BEB5 sub_FFF3BEB5 | 57B | ghidra | callers(2): sub_FFF368DF, sub_FFF3A24B */
undefined4 sub_FFF3BEB5(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_0000c0d9 == 0x90) || (DAT_0000c0d9 == 0x8f)) ||
   (iVar1 = sub_FFF3C35B(0x69), iVar1 != 0)) ||
  ((iVar1 = sub_FFF3C35B(0x83), iVar1 != 0 || (iVar1 = sub_FFF3C35B(0x43), iVar1 != 0)))) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF3BEEE sub_FFF3BEEE | 75B | ghidra | callers(1): sub_FFF11D3E */
undefined4 sub_FFF3BEEE(char param_1)
{
 undefined *puVar1;
 char cVar3;
 int iVar2;
 undefined4 uVar4;
 uVar4 = 1;
 puVar1 = sub_FFF3BD1D((uint)DAT_0000c0d9);
 if ((((0x24 < DAT_0000c0d9) || ((param_1 == '\0' && ((puVar1[0x12] & 0x10) == 0)))) ||
   ((param_1 != '\0' && ((puVar1[0x12] & 8) == 0)))) ||
  ((cVar3 = sub_FFF36ECD(), cVar3 != '\0' ||
   ((cVar3 = sub_FFF10EC0(), cVar3 != '\0' && (iVar2 = sub_FFF10EEE(), iVar2 == 0)))))) {
  uVar4 = 0;
 }
 return uVar4;
}

/* @@ 0xFFF3BF39 sub_FFF3BF39 | 54B | ghidra | callers(1): sub_FFF37AED */
undefined * sub_FFF3BF39(uint param_1,char param_2)
{
 uint uVar1;
 undefined *puVar2;
 uVar1 = param_1 & 0xffff;
 puVar2 = &DAT_fff8625c + (uVar1 - 0x25) * 0x18;
 if (((uVar1 == 0x6c) || (uVar1 == 0xaa)) || (uVar1 == 0xca)) {
  if (param_2 == '\0') {
   return puVar2;
  }
 }
 else {
  if (uVar1 != 0xce) {
   return puVar2;
  }
  if (param_2 != '\0') {
   return puVar2;
  }
 }
 return &DAT_fff9ca4d;
}

/* @@ 0xFFF3BF6F sub_FFF3BF6F | 303B | ghidra | callers(99): sub_FFF08DD6, sub_FFF0911D, sub_FFF0BBF7, sub_FFF0C94B, sub_FFF0F26C */
undefined4 sub_FFF3BF6F(void)
{
 byte bVar3;
 int iVar1;
 undefined4 uVar2;
 uint uVar4;
 if (DAT_0000c0d9 < 0x25) {
  uVar4 = (uint)DAT_000036aa;
  if (uVar4 == 0xffff) {
   uVar4 = (uint)DAT_0000c0db;
  }
LAB_fff3bff6:
  if (DAT_0000c0d9 != 7) goto LAB_fff3bffa;
  sub_FFF22661();
 }
 else {
  DAT_0000c0f4 = DAT_0000c0f4 - 1;
  uVar4 = (uint)*(ushort *)(&DAT_0000c0e0 + (uint)DAT_0000c0f4 * 2);
  if (DAT_0000c0f4 == 0) {
   bVar3 = sub_FFF36DC8();
   if (bVar3 != 0) {
    DAT_0000c0f5 = DAT_0000c0f7;
    DAT_0000c0f9 = DAT_0000c0fb;
    if (DAT_0000bf33 == '\0') {
     bVar3 = sub_FFF36DC8();
     if (bVar3 == 2) {
      uVar4 = (uint)DAT_0000c0f7;
     }
    }
    else {
     uVar4 = (uint)DAT_0000c0fb;
    }
   }
   if (*(short *)(&PTR_DAT_fff85ed4 + uVar4 * 6) == -1) {
    uVar4 = (uint)DAT_0000c0db;
   }
   sub_FFF6B32D();
   sub_FFF287BA((ushort)uVar4);
   goto LAB_fff3bff6;
  }
LAB_fff3bffa:
  if ((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) {
   sub_FFF6B1BC();
  }
 }
 iVar1 = sub_FFF53E55(DAT_0000c0d9);
 if ((iVar1 == 0) || (iVar1 = sub_FFF53E55((short)uVar4), iVar1 != 0)) {
  iVar1 = sub_FFF513C1(DAT_0000c0d9);
  if ((iVar1 == 0) || (iVar1 = sub_FFF513C1((short)uVar4), iVar1 != 0)) {
   iVar1 = sub_FFF3BE10(DAT_0000c0d9);
   if (iVar1 == 0) {
    if (DAT_0000c0d9 != 0x8c) {
     if ((DAT_0000c0d9 == 0x97) || (DAT_0000c0d9 == 0x9c)) {
      sub_FFF4C660();
      goto LAB_fff3c091;
     }
     if (DAT_0000c0d9 == 0x9e) {
      sub_FFF4C675();
      goto LAB_fff3c091;
     }
     if (DAT_0000c0d9 == 0x57) {
      sub_FFF4FED7();
      goto LAB_fff3c091;
     }
     if ((DAT_0000c0d9 != 0x77) && (DAT_0000c0d9 != 0x78)) goto LAB_fff3c091;
    }
    sub_FFF54CBF(0);
   }
   else {
    sub_FFF5666E();
   }
  }
  else {
   sub_FFF50A3E();
  }
 }
 else {
  sub_FFF53630();
 }
LAB_fff3c091:
 sub_FFF55051();
 uVar2 = sub_FFF3C13B(uVar4,1);
 return uVar2;
}

/* @@ 0xFFF3C09E sub_FFF3C09E | 48B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3C09E(char param_1)
{
 DAT_000036aa = DAT_0000c0de;
 if ((param_1 == '\0') && (0x24 < DAT_0000c0d9)) {
  DAT_0000c0d9 = DAT_0000c0de;
  DAT_0000c0f4 = 0;
 }
 DAT_0000d921 = 0;
 return;
}

/* @@ 0xFFF3C0CE sub_FFF3C0CE | 31B | ghidra | callers(1): sub_FFF2C0EB */
undefined4 sub_FFF3C0CE(uint param_1,undefined1 *param_2)
{
 undefined4 uVar1;
 if (*(code **)(&DAT_fff86254 + ((param_1 & 0xffff) - 0x25) * 0x18) == (code *)0x0) {
  *param_2 = 1;
  return 0;
 }
 uVar1 = (**(code **)(&DAT_fff86254 + ((param_1 & 0xffff) - 0x25) * 0x18))(param_2);
 return uVar1;
}

/* @@ 0xFFF3C0ED sub_FFF3C0ED | 489B | ghidra | callers(113): sub_FFF1B9B1, sub_FFF1EDBE, sub_FFF1EE5B, sub_FFF1EEB5, sub_FFF1F0CD */
void sub_FFF3C0ED(ushort param_1)
{
 uint uVar1;
 ushort uVar2;
 int iVar3;
 undefined *puVar4;
 byte bVar5;
 uint uVar6;
 uint uVar7;
 byte bStack_14;
 uVar1 = (uint)DAT_0000c0d9;
 uVar7 = (uint)param_1;
 if ((0x24 < uVar1) && (uVar7 < 0x25)) {
  DAT_0000c0f4 = 0;
 }
 bVar5 = DAT_0000c0f4;
 if (0x24 < uVar7) {
  *(ushort *)(&DAT_0000c0e0 + (uint)DAT_0000c0f4 * 2) = DAT_0000c0d9;
  if (uVar1 < 0x25) {
   DAT_0000c0f4 = 1;
  }
  else if (*(short *)(&PTR_DAT_fff8624a + (uVar1 - 0x25) * 6) != 0) {
   DAT_0000c0f4 = bVar5 + 1;
  }
 }
 uVar2 = DAT_0000c0d9;
 DAT_0000d922 = 0;
 DAT_000036ae = DAT_0000c0d9;
 if (0xd1 < uVar7) {
  uVar7 = 0;
 }
 DAT_0000c0d9 = (ushort)uVar7;
 iVar3 = sub_FFF3BD44(uVar2);
 if ((iVar3 != 0) || (DAT_000036ae == 0x29)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
 }
 if (uVar7 != DAT_000036ae) {
  sub_FFF24F2D();
  sub_FFF11A3B();
 }
 if ((((uVar7 == 0x26) && (DAT_000036ae == 0x57)) && (DAT_0000341e != 100)) &&
  (DAT_0000341e != 0x65)) {
  sub_FFF4FED7();
 }
 puVar4 = sub_FFF3BD1D(uVar7);
 uVar1 = *(uint *)(puVar4 + 0x10);
 bStack_14 = (byte)(uVar1 >> 0x18);
 if (((bStack_14 >> 6 == 1) && (DAT_0000c0db == 0x11)) || (bStack_14 >> 6 == 2)) {
  sub_FFF17D3C();
 }
 uVar6 = (bStack_14 & 0x3f) >> 4;
 if (((uVar6 == 1) && (DAT_0000c0db == 0xe)) ||
  (((uVar6 == 2 && (DAT_000036ae < 0x25)) || (uVar6 == 3)))) {
  sub_FFF688F6();
 }
 uVar6 = (bStack_14 & 0xf) >> 2;
 if (((uVar6 == 1) && (DAT_0000c0db == 0x19)) || (uVar6 == 2)) {
  sub_FFF140A9();
 }
 if ((((bStack_14 & 3) == 1) && (DAT_0000c0db == 0x12)) || ((bStack_14 & 3) == 2)) {
  DAT_00008ce0 = DAT_00008ce0 | 0x40;
 }
 if ((uVar1 & 0x800000) != 0) {
  sub_FFF3ACD7();
 }
 if ((uVar1 & 0x400000) != 0) {
  sub_FFF238F8();
 }
 if (((uVar1 & 0x200000) != 0) && (((DAT_0000c101 & 0x7f) >> 3 & 2) == 0)) {
  sub_FFF3A18B();
 }
 if (((uVar1 & 0x100000) != 0) && (((DAT_0000c101 & 0x7f) >> 3 & 2) != 0)) {
  sub_FFF3A18B();
 }
 if ((uVar1 & 0x80000) != 0) {
  sub_FFF423A3();
 }
 if ((uVar1 & 0x40000) != 0) {
  sub_FFF3E411('\0');
 }
 if (uVar7 < 0x25) {
  if (*(short *)(puVar4 + 4) != -1) {
   DAT_0000c0db = *(short *)(puVar4 + 4);
  }
  DAT_000036a8 = *puVar4;
  DAT_000036aa = *(undefined2 *)(puVar4 + 2);
  DAT_000036ad = 0xff;
  DAT_000036ac = puVar4[6];
  DAT_0000c0de = DAT_000036aa;
 }
 else {
  DAT_000036a8 = *puVar4;
  DAT_000036ac = 0xff;
  DAT_000036ad = puVar4[6];
 }
 sub_FFF3C400();
 iVar3 = sub_FFF36DD6();
 if ((iVar3 != 0) && (bVar5 = sub_FFF36DC8(), bVar5 == 2)) {
  DAT_0000c0f5 = DAT_0000c0d9;
  DAT_0000c0f7 = DAT_0000c0db;
 }
 (**(code **)(puVar4 + 8))();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF3C13B sub_FFF3C13B | 411B | ghidra | callers(0):  */
undefined4 sub_FFF3C13B(uint param_1,undefined1 param_2)
{
 uint uVar1;
 ushort uVar2;
 int iVar3;
 undefined *puVar4;
 byte bVar6;
 undefined4 uVar5;
 uint uVar7;
 uint uVar8;
 byte local_14;
 uVar2 = DAT_0000c0d9;
 uVar8 = param_1 & 0xffff;
 DAT_000036ae = DAT_0000c0d9;
 if (0xd1 < uVar8) {
  uVar8 = 0;
 }
 DAT_0000c0d9 = (ushort)uVar8;
 DAT_0000d922 = param_2;
 iVar3 = sub_FFF3BD44(uVar2);
 if ((iVar3 != 0) || (DAT_000036ae == 0x29)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
 }
 if (uVar8 != DAT_000036ae) {
  sub_FFF24F2D();
  sub_FFF11A3B();
 }
 if ((((uVar8 == 0x26) && (DAT_000036ae == 0x57)) && (DAT_0000341e != 100)) &&
  (DAT_0000341e != 0x65)) {
  sub_FFF4FED7();
 }
 puVar4 = sub_FFF3BD1D(uVar8);
 uVar1 = *(uint *)(puVar4 + 0x10);
 local_14 = (byte)(uVar1 >> 0x18);
 if (((local_14 >> 6 == 1) && (DAT_0000c0db == 0x11)) || (local_14 >> 6 == 2)) {
  sub_FFF17D3C();
 }
 uVar7 = (local_14 & 0x3f) >> 4;
 if (((uVar7 == 1) && (DAT_0000c0db == 0xe)) ||
  (((uVar7 == 2 && (DAT_000036ae < 0x25)) || (uVar7 == 3)))) {
  sub_FFF688F6();
 }
 uVar7 = (local_14 & 0xf) >> 2;
 if (((uVar7 == 1) && (DAT_0000c0db == 0x19)) || (uVar7 == 2)) {
  sub_FFF140A9();
 }
 if ((((local_14 & 3) == 1) && (DAT_0000c0db == 0x12)) || ((local_14 & 3) == 2)) {
  DAT_00008ce0 = DAT_00008ce0 | 0x40;
 }
 if ((uVar1 & 0x800000) != 0) {
  sub_FFF3ACD7();
 }
 if ((uVar1 & 0x400000) != 0) {
  sub_FFF238F8();
 }
 if (((uVar1 & 0x200000) != 0) && (((DAT_0000c101 & 0x7f) >> 3 & 2) == 0)) {
  sub_FFF3A18B();
 }
 if (((uVar1 & 0x100000) != 0) && (((DAT_0000c101 & 0x7f) >> 3 & 2) != 0)) {
  sub_FFF3A18B();
 }
 if ((uVar1 & 0x80000) != 0) {
  sub_FFF423A3();
 }
 if ((uVar1 & 0x40000) != 0) {
  sub_FFF3E411('\0');
 }
 if (uVar8 < 0x25) {
  if (*(short *)(puVar4 + 4) != -1) {
   DAT_0000c0db = *(short *)(puVar4 + 4);
  }
  DAT_000036a8 = *puVar4;
  DAT_000036aa = *(undefined2 *)(puVar4 + 2);
  DAT_000036ad = 0xff;
  DAT_000036ac = puVar4[6];
  DAT_0000c0de = DAT_000036aa;
 }
 else {
  DAT_000036a8 = *puVar4;
  DAT_000036ac = 0xff;
  DAT_000036ad = puVar4[6];
 }
 sub_FFF3C400();
 iVar3 = sub_FFF36DD6();
 if ((iVar3 != 0) && (bVar6 = sub_FFF36DC8(), bVar6 == 2)) {
  DAT_0000c0f5 = DAT_0000c0d9;
  DAT_0000c0f7 = DAT_0000c0db;
 }
 uVar5 = (**(code **)(puVar4 + 8))();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return uVar5;
}

/* @@ 0xFFF3C2D6 sub_FFF3C2D6 | 18B | ghidra | callers(14): sub_FFF156B8, sub_FFF16962, sub_FFF1F80B, sub_FFF341EE, sub_FFF341FC */
void sub_FFF3C2D6(void)
{
 while (DAT_0000c0f4 != '\0') {
  sub_FFF3BF6F();
 }
 return;
}

/* @@ 0xFFF3C2E8 sub_FFF3C2E8 | 24B | ghidra | callers(0):  */
void sub_FFF3C2E8(void)
{
 if ((((DAT_0000c0d9 == 3) || (DAT_0000c0d9 == 5)) || (DAT_0000c0d9 == 6)) || (DAT_0000c0d9 == 7))
 {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C300 sub_FFF3C300 | 30B | ghidra | callers(16): sub_FFF08DD6, sub_FFF0911D, sub_FFF0A0F0, sub_FFF0A3BA, sub_FFF200F0 */
void sub_FFF3C300(short param_1)
{
 while ((DAT_0000c0f4 != '\0' && (param_1 != DAT_0000c0d9))) {
  sub_FFF3BF6F();
 }
 return;
}

/* @@ 0xFFF3C31E sub_FFF3C31E | 46B | ghidra | callers(4): sub_FFF21A70, sub_FFF4184B, sub_FFF4394F, sub_FFF6A105 */
void sub_FFF3C31E(void)
{
 sub_FFF373DE();
 sub_FFF1104E();
 DAT_0000af79 = 0;
 sub_FFF3C2D6();
 sub_FFF3C2E8();
 return;
}

/* @@ 0xFFF3C334 sub_FFF3C334 | 39B | ghidra | callers(3): sub_FFF0911D, sub_FFF3BE81, sub_FFF3C35B */
undefined4 sub_FFF3C334(short param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_0000c0f4;
 do {
  if (uVar1 == 0) {
   return 0;
  }
  uVar1 = uVar1 - 1 & 0xff;
 } while (*(short *)(&DAT_0000c0e0 + uVar1 * 2) != param_1);
 return 1;
}

/* @@ 0xFFF3C35B sub_FFF3C35B | 33B | ghidra | callers(9): sub_FFF08DD6, sub_FFF0911D, sub_FFF0A0F0, sub_FFF0A3BA, sub_FFF368DF */
undefined4 sub_FFF3C35B(short param_1)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF3C334(param_1);
 uVar2 = 0;
 if ((iVar1 != 0) || (param_1 == DAT_0000c0d9)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF3C37C sub_FFF3C37C | 22B | ghidra | callers(1): sub_FFF3EFFB */
void sub_FFF3C37C(void)
{
 sub_FFF3C2D6();
 DAT_0000c0f5 = DAT_0000c0d9;
 DAT_0000c0f7 = DAT_0000c0db;
 sub_FFF3C0ED(0x22);
 return;
}

/* @@ 0xFFF3C392 sub_FFF3C392 | 27B | ghidra | callers(1): sub_FFF3EFFB */
void sub_FFF3C392(void)
{
 sub_FFF3C2D6();
 DAT_0000c0d9 = DAT_0000c0f5;
 DAT_0000c0db = DAT_0000c0f7;
 sub_FFF3C0ED(DAT_0000c0f7);
 sub_FFF24F2D();
 sub_FFF11A3B();
 return;
}

/* @@ 0xFFF3C3AD sub_FFF3C3AD | 83B | ghidra | callers(1): sub_FFF3F0DB */
void sub_FFF3C3AD(char param_1,char param_2)
{
 ushort uVar1;
 uVar1 = DAT_0000c0db;
 if (param_1 == '\0') {
  if (param_2 != '\0') {
   DAT_0000c0f9 = DAT_0000c0d9;
   DAT_0000c0fb = DAT_0000c0db;
   DAT_0000c0db = DAT_0000c0f7;
   if (0x24 < DAT_0000c0d9) {
    DAT_0000c0f9 = DAT_0000c0d9;
    DAT_0000c0fb = uVar1;
    return;
   }
   DAT_0000c0d9 = DAT_0000c0f5;
   uVar1 = DAT_0000c0f7;
   goto LAB_fff3c3fc;
  }
  DAT_0000c0f7 = DAT_0000c0db;
  DAT_0000c0f5 = DAT_0000c0d9;
 }
 else {
  DAT_0000c0de = DAT_0000c0fb;
 }
 DAT_0000c0db = DAT_0000c0fb;
 if (0x24 < DAT_0000c0d9) {
  DAT_0000c0db = DAT_0000c0fb;
  return;
 }
 DAT_0000c0d9 = DAT_0000c0f9;
 uVar1 = DAT_0000c0f9;
LAB_fff3c3fc:
 sub_FFF3C0ED(uVar1);
 return;
}

/* @@ 0xFFF3C400 sub_FFF3C400 | 94B | ghidra | callers(1): sub_FFF3C0ED */
void sub_FFF3C400(void)
{
 int iVar1;
 if (DAT_0000bf33 != '\0') {
  if (DAT_0000c0d9 == 0xd) {
   iVar1 = 1;
  }
  else if (DAT_0000c0d9 == 0x1a) {
   iVar1 = 2;
  }
  else if (DAT_0000c0d9 == 0xc) {
   iVar1 = 3;
  }
  else if (DAT_0000c0d9 == 0x19) {
   iVar1 = 4;
  }
  else {
   iVar1 = 0;
  }
  if ((&DAT_fff8ccd4)[iVar1 * 2] != -1) {
   DAT_000036aa = (&DAT_fff8ccd4)[iVar1 * 2];
  }
  if (*(short *)(&UNK_fff8ccd6 + iVar1 * 4) != -1) {
   DAT_0000c0db = *(short *)(&UNK_fff8ccd6 + iVar1 * 4);
  }
 }
 return;
}

/* @@ 0xFFF3C45E sub_FFF3C45E | 52B | ghidra | callers(1): sub_FFF39FB2 */
void sub_FFF3C45E(char param_1)
{
 if ((DAT_0000c0d9 == 9) || (param_1 == '\0')) {
  return;
 }
 sub_FFF34AA5();
 while (2 < DAT_0000c0d9) {
  sub_FFF3BF6F();
 }
 if (DAT_0000c0d9 != 0) {
  sub_FFF3C0ED(0);
 }
 sub_FFF3C0ED(9);
 return;
}

/* @@ 0xFFF3C492 sub_FFF3C492 | 75B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3C492(void)
{
 undefined *puVar1;
 ushort uVar2;
 char cVar3;
 cVar3 = -1;
 puVar1 = sub_FFF3BD1D((uint)DAT_0000c0d9);
 do {
  if ((puVar1[0x11] & 1) == 0) {
LAB_fff3c4bf:
   if (cVar3 == '\0') {
    uVar2 = 0;
    if (DAT_0000bf33 != '\0') {
     uVar2 = 0x22;
    }
    sub_FFF3C0ED(uVar2);
   }
   return;
  }
  if (cVar3 == '\0') {
   cVar3 = '\0';
   goto LAB_fff3c4bf;
  }
  sub_FFF3BF6F();
  cVar3 = cVar3 + -1;
  puVar1 = sub_FFF3BD1D((uint)DAT_0000c0d9);
 } while( true );
}

/* @@ 0xFFF3C4DD sub_FFF3C4DD | 16B | ghidra | callers(6): sub_FFF07CB4, sub_FFF07E0E, sub_FFF07EF7, sub_FFF07FAC, sub_FFF0894A */
void sub_FFF3C4DD(void)
{
 if (DAT_0000c0d9 == 0xcb) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C4ED sub_FFF3C4ED | 16B | ghidra | callers(1): sub_FFF08AFC */
void sub_FFF3C4ED(void)
{
 if (DAT_0000c0d9 == 0xcc) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C4FD sub_FFF3C4FD | 15B | ghidra | callers(9): sub_FFF07938, sub_FFF07B3A, sub_FFF07C70, sub_FFF07CB4, sub_FFF07E0E */
void sub_FFF3C4FD(void)
{
 if (DAT_0000c0d9 == 0xb) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C50C sub_FFF3C50C | 15B | ghidra | callers(9): sub_FFF07938, sub_FFF07B3A, sub_FFF07C70, sub_FFF07CB4, sub_FFF07E0E */
void sub_FFF3C50C(void)
{
 if (DAT_0000c0d9 == 0xc) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C51B sub_FFF3C51B | 16B | ghidra | callers(8): sub_FFF07EF7, sub_FFF0A281, sub_FFF21A70, sub_FFF2237E, sub_FFF3E8D8 */
void sub_FFF3C51B(void)
{
 if (DAT_0000c0d9 == 0x24) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C52B sub_FFF3C52B | 11B | ghidra | callers(0):  */
void sub_FFF3C52B(void)
{
 sub_FFF3C0ED(DAT_000036ae);
 return;
}

/* @@ 0xFFF3C536 sub_FFF3C536 | 48B | ghidra | callers(1): sub_FFF0A1FA */
void sub_FFF3C536(void)
{
 int iVar1;
 short sVar2;
 iVar1 = sub_FFF3C35B(0x86);
 if (iVar1 == 0) {
  iVar1 = sub_FFF3C35B(0xa1);
  if (iVar1 == 0) {
   return;
  }
  sub_FFF1104E();
  sub_FFF373DE();
  sVar2 = 0xa0;
 }
 else {
  sub_FFF1104E();
  sub_FFF373DE();
  sVar2 = 0x83;
 }
 sub_FFF3C300(sVar2);
 return;
}

/* @@ 0xFFF3C566 sub_FFF3C566 | 28B | ghidra | callers(14): sub_FFF07EF7, sub_FFF0A281, sub_FFF21A70, sub_FFF222FA, sub_FFF2237E */
void sub_FFF3C566(void)
{
 if (((DAT_0000c0d9 == 0xbb) || (DAT_0000c0d9 == 0xbc)) || (DAT_0000c0d9 == 0xbd)) {
  sub_FFF1104E();
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C582 sub_FFF3C582 | 38B | ghidra | callers(14): sub_FFF07EF7, sub_FFF0A281, sub_FFF21A70, sub_FFF222FA, sub_FFF2237E */
void sub_FFF3C582(void)
{
 int iVar1;
 iVar1 = sub_FFF3C35B(0x84);
 if ((iVar1 == 0) && (DAT_0000c0d9 != 0x85)) {
  return;
 }
 sub_FFF1104E();
 sub_FFF373DE();
 sub_FFF3C300(0x83);
 return;
}

/* @@ 0xFFF3C5A8 sub_FFF3C5A8 | 20B | ghidra | callers(15): sub_FFF07EF7, sub_FFF08046, sub_FFF21A70, sub_FFF222FA, sub_FFF2237E */
void sub_FFF3C5A8(void)
{
 if (DAT_0000c0d9 == 0xc5) {
  sub_FFF373DE();
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF3C5BC sub_FFF3C5BC | 9B | ghidra | callers(0):  */
undefined2 sub_FFF3C5BC(void)
{
 return DAT_000036ae;
}

/* @@ 0xFFF3C5C5 sub_FFF3C5C5 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF3C5C5(undefined1 *param_1)
{
 *param_1 = 2;
 return 1;
}

/* @@ 0xFFF3C5CB sub_FFF3C5CB | 56B | ghidra | callers(0):  */
undefined4 sub_FFF3C5CB(undefined1 *param_1)
{
 undefined4 uVar1;
 if ((DAT_0000c3e3 == '\x01') || (DAT_00011ad4 == '\x01')) {
  uVar1 = 1;
  *param_1 = 2;
  sub_FFF10FAE(0x47,'\x01',0);
 }
 else {
  uVar1 = sub_FFF6AC8C(param_1);
 }
 return uVar1;
}

/* @@ 0xFFF3C603 sub_FFF3C603 | 29B | ghidra | callers(0):  */
bool sub_FFF3C603(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF6B3C0(0xe);
 if (bVar1) {
  sub_FFF6B3F3();
  *param_1 = 2;
 }
 return bVar1;
}

/* @@ 0xFFF3C620 sub_FFF3C620 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF3C620(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000c3ed == '\x01') || (DAT_0000c3ee == '\x01')) {
  sub_FFF10FAE(0x5b,'\x01',0);
  uVar1 = 1;
  *param_1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF3C64A sub_FFF3C64A | 39B | ghidra | callers(0):  */
bool sub_FFF3C64A(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = DAT_0000c430 == '\x01';
 if (bVar1) {
  sub_FFF10FAE(0x48,'\x01',0);
  *param_1 = 2;
 }
 return bVar1;
}

/* @@ 0xFFF3C671 sub_FFF3C671 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF3C671(undefined1 *param_1)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (((DAT_0000bf33 != '\0') || (cVar1 = sub_FFF435AA(), cVar1 != '\0')) ||
  ((DAT_0000d3be & 0x80) != 0)) {
  uVar2 = 1;
  *param_1 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3C69F sub_FFF3C69F | 32B | ghidra | callers(0):  */
undefined4 sub_FFF3C69F(undefined1 *param_1)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = sub_FFF435AA();
 uVar2 = 0;
 if ((cVar1 != '\0') || ((DAT_0000d3be & 0x80) != 0)) {
  uVar2 = 1;
  *param_1 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3C6BF sub_FFF3C6BF | 60B | ghidra | callers(0):  */
undefined4 sub_FFF3C6BF(undefined1 *param_1)
{
 undefined4 uVar1;
 undefined4 uVar2;
 char local_c;
 uVar2 = 0;
 if ((DAT_0000bf33 == '\0') && ((DAT_0000d5a8 & 0x80) == 0)) {
  uVar1 = sub_FFF4F9DB();
  local_c = (char)((uint)uVar1 >> 0x18);
  if (local_c == '\0') {
   *param_1 = 0;
   uVar2 = 1;
  }
 }
 else {
  uVar2 = 1;
  *param_1 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3C6FB sub_FFF3C6FB | 103B | ghidra | callers(0):  */
undefined4 sub_FFF3C6FB(undefined1 *param_1)
{
 undefined4 uVar1;
 undefined4 uVar2;
 undefined4 uVar3;
 char local_10;
 char local_c;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar3 = 0;
 if ((((DAT_0000bf33 == '\0') && ((DAT_0000d5c6 & 6) != 0)) && ((DAT_0000d3be & 0x40) == 0)) &&
  ((DAT_0000d5a8 & 0x80) == 0)) {
  uVar1 = sub_FFF4FA11();
  uVar2 = sub_FFF4FA47();
  local_10 = (char)((uint)uVar1 >> 0x18);
  if ((local_10 == '\0') || (local_c = (char)((uint)uVar2 >> 0x18), local_c == '\0')) {
   *param_1 = 0;
   uVar3 = 1;
  }
 }
 else {
  uVar3 = 1;
  *param_1 = 2;
 }
 return uVar3;
}

/* @@ 0xFFF3C762 sub_FFF3C762 | 19B | ghidra | callers(0):  */
bool sub_FFF3C762(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = (DAT_0000d5a8 & 0x80) != 0;
 if (bVar1) {
  *param_1 = 2;
 }
 return bVar1;
}

/* @@ 0xFFF3C775 sub_FFF3C775 | 27B | ghidra | callers(0):  */
bool sub_FFF3C775(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF4D226();
 if (iVar1 == 0) {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return iVar1 == 0;
}

/* @@ 0xFFF3C790 sub_FFF3C790 | 64B | ghidra | callers(0):  */
bool sub_FFF3C790(undefined1 *param_1)
{
 char cVar1;
 sub_FFF3E934();
 sub_FFF3EA12();
 cVar1 = '\0';
 if (((DAT_0000d3be & 0x40) != 0) || ((DAT_0000d5c6 & 6) == 0)) {
  cVar1 = '\x01';
 }
 cVar1 = sub_FFF5AE91(cVar1);
 if (cVar1 == '\0') {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return cVar1 == '\0';
}

/* @@ 0xFFF3C7D0 sub_FFF3C7D0 | 41B | ghidra | callers(0):  */
undefined4 sub_FFF3C7D0(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF4B324();
 if (iVar1 == 1) {
  *param_1 = 0;
 }
 else {
  iVar1 = sub_FFF565B0(2);
  if (iVar1 == 0) {
   *param_1 = 1;
   return 0;
  }
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF3C7F9 sub_FFF3C7F9 | 89B | ghidra | callers(0):  */
undefined4 sub_FFF3C7F9(undefined1 *param_1)
{
 uint uVar1;
 char cVar4;
 int iVar2;
 byte bVar5;
 uint uVar3;
 uint uVar6;
 cVar4 = sub_FFF57C7C(2);
 if ((cVar4 == '\0') && (iVar2 = sub_FFF4D474(), iVar2 == 0)) {
  bVar5 = sub_FFF4D4AC();
  uVar3 = (uint)bVar5;
  if (uVar3 != 0) {
   uVar6 = 0;
   while ((uVar1 = uVar6 & 0xff, uVar1 < uVar3 && (iVar2 = sub_FFF4D48E(uVar1), iVar2 == 0))) {
    uVar6 = uVar1 + 1;
   }
   if (uVar1 < uVar3) {
    sub_FFF53046((byte)uVar6,bVar5,2);
    *param_1 = 1;
    return 0;
   }
  }
  *param_1 = 2;
 }
 else {
  *param_1 = 0;
 }
 return 1;
}

/* @@ 0xFFF3C852 sub_FFF3C852 | 27B | ghidra | callers(0):  */
bool sub_FFF3C852(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF4B324();
 if (iVar1 == 1) {
  *param_1 = 0;
 }
 else {
  *param_1 = 1;
 }
 return iVar1 == 1;
}

/* @@ 0xFFF3C86D sub_FFF3C86D | 35B | ghidra | callers(0):  */
undefined4 sub_FFF3C86D(undefined1 *param_1)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF4D226();
 uVar2 = 0;
 if ((iVar1 == 0) || (iVar1 = sub_FFF4D14F(), iVar1 == 0)) {
  *param_1 = 2;
  uVar2 = 1;
 }
 else {
  *param_1 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF3C890 sub_FFF3C890 | 39B | ghidra | callers(0):  */
bool sub_FFF3C890(undefined1 *param_1)
{
 int iVar1;
 char cVar2;
 iVar1 = sub_FFF4D14F();
 cVar2 = sub_FFF5AE91(iVar1 == 0);
 if (cVar2 == '\0') {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return cVar2 == '\0';
}

/* @@ 0xFFF3C8B7 sub_FFF3C8B7 | 41B | ghidra | callers(0):  */
undefined4 sub_FFF3C8B7(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF4B324();
 if (iVar1 == 1) {
  *param_1 = 0;
 }
 else {
  iVar1 = sub_FFF565B0(1);
  if (iVar1 == 0) {
   *param_1 = 1;
   return 0;
  }
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF3C8E0 sub_FFF3C8E0 | 89B | ghidra | callers(0):  */
undefined4 sub_FFF3C8E0(undefined1 *param_1)
{
 uint uVar1;
 char cVar4;
 int iVar2;
 byte bVar5;
 uint uVar3;
 uint uVar6;
 cVar4 = sub_FFF57C7C(2);
 if ((cVar4 == '\0') && (iVar2 = sub_FFF4D474(), iVar2 == 0)) {
  bVar5 = sub_FFF4D4AC();
  uVar3 = (uint)bVar5;
  if (uVar3 != 0) {
   uVar6 = 0;
   while ((uVar1 = uVar6 & 0xff, uVar1 < uVar3 && (iVar2 = sub_FFF4D48E(uVar1), iVar2 == 0))) {
    uVar6 = uVar1 + 1;
   }
   if (uVar1 < uVar3) {
    sub_FFF53046((byte)uVar6,bVar5,1);
    *param_1 = 1;
    return 0;
   }
  }
  *param_1 = 2;
 }
 else {
  *param_1 = 0;
 }
 return 1;
}

/* @@ 0xFFF3C939 sub_FFF3C939 | 27B | ghidra | callers(0):  */
bool sub_FFF3C939(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF4D14F();
 if (iVar1 == 0) {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return iVar1 == 0;
}

/* @@ 0xFFF3C954 sub_FFF3C954 | 29B | ghidra | callers(0):  */
bool sub_FFF3C954(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF4D0E7('\0');
 if (iVar1 == 0) {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return iVar1 == 0;
}

/* @@ 0xFFF3C971 sub_FFF3C971 | 48B | ghidra | callers(0):  */
undefined4 sub_FFF3C971(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF54E36();
 if ((DAT_0000c34a != '\0') && ((bVar1 || (bVar1 = sub_FFF5C68F(), bVar1)))) {
  *param_1 = 1;
  return 0;
 }
 *param_1 = 2;
 return 1;
}

/* @@ 0xFFF3C9A1 sub_FFF3C9A1 | 99B | ghidra | callers(0):  */
undefined4 sub_FFF3C9A1(undefined1 *param_1)
{
 uint uVar1;
 char cVar4;
 int iVar2;
 byte bVar5;
 uint uVar3;
 uint uVar6;
 cVar4 = sub_FFF57C7C(2);
 if (((cVar4 == '\0') && (cVar4 = sub_FFF57C7C(3), cVar4 == '\0')) &&
  (iVar2 = sub_FFF4D381(), iVar2 == 0)) {
  bVar5 = sub_FFF4D3BE();
  uVar3 = (uint)bVar5;
  if (uVar3 != 0) {
   uVar6 = 0;
   while ((uVar1 = uVar6 & 0xff, uVar1 < uVar3 && (iVar2 = sub_FFF4D399(uVar1), iVar2 == 0))) {
    uVar6 = uVar1 + 1;
   }
   if (uVar1 < uVar3) {
    sub_FFF53046((byte)uVar6,bVar5,0);
    *param_1 = 1;
    return 0;
   }
  }
  *param_1 = 2;
 }
 else {
  *param_1 = 0;
 }
 return 1;
}

/* @@ 0xFFF3CA04 sub_FFF3CA04 | 50B | ghidra | callers(1): sub_FFF3CC6D */
void sub_FFF3CA04(uint param_1)
{
 uint uVar1;
 uVar1 = param_1 & 0xff;
 if (((&DAT_0000c2e7)[uVar1] != '\0') || ((&DAT_0000c2ee)[uVar1] != '\x19')) {
  (&DAT_0000c2f5)[uVar1] = 5;
  (&DAT_0000c2fa)[uVar1] = 5;
 }
 return;
}

/* @@ 0xFFF3CA36 sub_FFF3CA36 | 52B | ghidra | callers(1): sub_FFF3CC12 */
void sub_FFF3CA36(uint param_1)
{
 uint uVar1;
 uVar1 = param_1 & 0xff;
 if (((&DAT_0000c2f5)[uVar1] != '\x05') || ((&DAT_0000c2fa)[uVar1] != '\x05')) {
  (&DAT_0000c2e7)[uVar1] = 0;
  (&DAT_0000c2ee)[uVar1] = 0x19;
 }
 return;
}

/* @@ 0xFFF3CA6A sub_FFF3CA6A | 1B | ghidra | callers(0):  */
void sub_FFF3CA6A(void)
{
 return;
}

/* @@ 0xFFF3CA6B sub_FFF3CA6B | 4B | ghidra | callers(0):  */
void sub_FFF3CA6B(void)
{
 sub_FFF18C06();
 return;
}

/* @@ 0xFFF3CA6F sub_FFF3CA6F | 13B | ghidra | callers(0):  */
void sub_FFF3CA6F(void)
{
 sub_FFF183BD();
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CA7C sub_FFF3CA7C | 9B | ghidra | callers(3): sub_FFF2C5E3, sub_FFF2C6C0, sub_FFF2C6CC */
void sub_FFF3CA7C(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x80;
 return;
}

/* @@ 0xFFF3CA85 sub_FFF3CA85 | 9B | ghidra | callers(0):  */
void sub_FFF3CA85(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 4;
 return;
}

/* @@ 0xFFF3CA8E sub_FFF3CA8E | 11B | ghidra | callers(0):  */
void sub_FFF3CA8E(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x60;
 return;
}

/* @@ 0xFFF3CA99 sub_FFF3CA99 | 9B | ghidra | callers(0):  */
void sub_FFF3CA99(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x80;
 return;
}

/* @@ 0xFFF3CAA2 sub_FFF3CAA2 | 24B | ghidra | callers(0):  */
void sub_FFF3CAA2(void)
{
 if (((DAT_0000d5a8 & 4) == 0) && ((DAT_0000d616 & 0x40) == 0)) {
  sub_FFF43463();
  return;
 }
 return;
}

/* @@ 0xFFF3CABA sub_FFF3CABA | 50B | ghidra | callers(0):  */
void sub_FFF3CABA(void)
{
 sub_FFF3EEF8();
 if (((DAT_0000d3be & 0x40) == 0) && ((DAT_0000d3c4 & 7) >> 1 != 0)) {
  sub_FFF06EFF();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0xe0;
 return;
}

/* @@ 0xFFF3CAEC sub_FFF3CAEC | 30B | ghidra | callers(0):  */
void sub_FFF3CAEC(void)
{
 if (DAT_0000c2c9 == '\0') {
  DAT_0000d929 = 0;
  return;
 }
 DAT_0000d929 = 1;
 sub_FFF14568(0);
 return;
}

/* @@ 0xFFF3CB0A sub_FFF3CB0A | 11B | ghidra | callers(0):  */
void sub_FFF3CB0A(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x60;
 return;
}

/* @@ 0xFFF3CB15 sub_FFF3CB15 | 4B | ghidra | callers(0):  */
void sub_FFF3CB15(void)
{
 sub_FFF04CA6();
 return;
}

/* @@ 0xFFF3CB19 sub_FFF3CB19 | 40B | ghidra | callers(0):  */
void sub_FFF3CB19(void)
{
 if (DAT_0000c2cc == '\0') {
  if ((DAT_0000c0cf & 8) == 0) {
   DAT_0000c0cf = DAT_0000c0cf & 0xef;
  }
  else {
   DAT_0000c0cf = DAT_0000c0cf | 0x10;
  }
  DAT_0000c0cf = DAT_0000c0cf & 0xf7;
  return;
 }
 if ((DAT_0000c0cf & 0x10) == 0) {
  DAT_0000c0cf = DAT_0000c0cf & 0xf7;
 }
 else {
  DAT_0000c0cf = DAT_0000c0cf | 8;
 }
 DAT_0000c0cf = DAT_0000c0cf & 0xef;
 return;
}

/* @@ 0xFFF3CB41 sub_FFF3CB41 | 4B | ghidra | callers(0):  */
void sub_FFF3CB41(void)
{
 sub_FFF35B28();
 return;
}

/* @@ 0xFFF3CB45 sub_FFF3CB45 | 15B | ghidra | callers(0):  */
void sub_FFF3CB45(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0xe0;
 return;
}

/* @@ 0xFFF3CB54 sub_FFF3CB54 | 13B | ghidra | callers(0):  */
void sub_FFF3CB54(void)
{
 sub_FFF06BE1(DAT_0000c31c);
 return;
}

/* @@ 0xFFF3CB61 sub_FFF3CB61 | 101B | ghidra | callers(1): sub_FFF3CB67 */
void sub_FFF3CB61(void)
{
 sub_FFF4FEE1('\x01');
 return;
}

/* @@ 0xFFF3CB67 sub_FFF3CB67 | 101B | ghidra | callers(0):  */
void sub_FFF3CB67(void)
{
 sub_FFF4FEE1('\x02');
 return;
}

/* @@ 0xFFF3CB6D sub_FFF3CB6D | 4B | ghidra | callers(0):  */
void sub_FFF3CB6D(void)
{
 sub_FFF4AFE6();
 return;
}

/* @@ 0xFFF3CB71 sub_FFF3CB71 | 4B | ghidra | callers(0):  */
void sub_FFF3CB71(void)
{
 sub_FFF4B000();
 return;
}

/* @@ 0xFFF3CB75 sub_FFF3CB75 | 9B | ghidra | callers(0):  */
void sub_FFF3CB75(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CB7E sub_FFF3CB7E | 9B | ghidra | callers(0):  */
void sub_FFF3CB7E(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return;
}

/* @@ 0xFFF3CB87 sub_FFF3CB87 | 41B | ghidra | callers(0):  */
void sub_FFF3CB87(void)
{
 if (DAT_0000c2d7 == '\0') {
  DAT_0000aa45 = DAT_0000aa45 & 0xbf | 0x20;
  DAT_0000da00 = 0;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return;
}

/* @@ 0xFFF3CBB0 sub_FFF3CBB0 | 6B | ghidra | callers(0):  */
bool sub_FFF3CBB0(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF3E43E(param_1 & 0xff);
 return bVar1;
}

/* @@ 0xFFF3CBB6 sub_FFF3CBB6 | 52B | ghidra | callers(17): sub_FFF3CBBA, sub_FFF3CBBE, sub_FFF3CBC2, sub_FFF3CBC6, sub_FFF3CBCA */
bool sub_FFF3CBB6(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0);
 return bVar1;
}

/* @@ 0xFFF3CBBA sub_FFF3CBBA | 10B | ghidra | callers(0):  */
bool sub_FFF3CBBA(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(1);
 return bVar1;
}

/* @@ 0xFFF3CBBE sub_FFF3CBBE | 10B | ghidra | callers(0):  */
bool sub_FFF3CBBE(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(2);
 return bVar1;
}

/* @@ 0xFFF3CBC2 sub_FFF3CBC2 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBC2(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(3);
 return bVar1;
}

/* @@ 0xFFF3CBC6 sub_FFF3CBC6 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBC6(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(4);
 return bVar1;
}

/* @@ 0xFFF3CBCA sub_FFF3CBCA | 10B | ghidra | callers(0):  */
bool sub_FFF3CBCA(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(5);
 return bVar1;
}

/* @@ 0xFFF3CBCE sub_FFF3CBCE | 10B | ghidra | callers(0):  */
bool sub_FFF3CBCE(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(6);
 return bVar1;
}

/* @@ 0xFFF3CBD2 sub_FFF3CBD2 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBD2(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(7);
 return bVar1;
}

/* @@ 0xFFF3CBD6 sub_FFF3CBD6 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBD6(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(8);
 return bVar1;
}

/* @@ 0xFFF3CBDA sub_FFF3CBDA | 10B | ghidra | callers(0):  */
bool sub_FFF3CBDA(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(9);
 return bVar1;
}

/* @@ 0xFFF3CBDE sub_FFF3CBDE | 10B | ghidra | callers(0):  */
bool sub_FFF3CBDE(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(10);
 return bVar1;
}

/* @@ 0xFFF3CBE2 sub_FFF3CBE2 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBE2(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0xb);
 return bVar1;
}

/* @@ 0xFFF3CBE6 sub_FFF3CBE6 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBE6(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0xc);
 return bVar1;
}

/* @@ 0xFFF3CBEA sub_FFF3CBEA | 10B | ghidra | callers(0):  */
bool sub_FFF3CBEA(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0xd);
 return bVar1;
}

/* @@ 0xFFF3CBEE sub_FFF3CBEE | 10B | ghidra | callers(0):  */
bool sub_FFF3CBEE(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0xe);
 return bVar1;
}

/* @@ 0xFFF3CBF2 sub_FFF3CBF2 | 10B | ghidra | callers(0):  */
bool sub_FFF3CBF2(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0xf);
 return bVar1;
}

/* @@ 0xFFF3CBF6 sub_FFF3CBF6 | 11B | ghidra | callers(0):  */
bool sub_FFF3CBF6(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0x10);
 return bVar1;
}

/* @@ 0xFFF3CBFB sub_FFF3CBFB | 11B | ghidra | callers(0):  */
bool sub_FFF3CBFB(void)
{
 bool bVar1;
 bVar1 = sub_FFF3CBB0(0x11);
 return bVar1;
}

/* @@ 0xFFF3CC00 sub_FFF3CC00 | 4B | ghidra | callers(0):  */
void sub_FFF3CC00(void)
{
 sub_FFF3E443();
 return;
}

/* @@ 0xFFF3CC04 sub_FFF3CC04 | 14B | ghidra | callers(0):  */
void sub_FFF3CC04(uint param_1)
{
 sub_FFF3CA36(param_1 & 0xff);
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CC12 sub_FFF3CC12 | 18B | ghidra | callers(3): sub_FFF3CC16, sub_FFF3CC1A, sub_FFF3CC1E */
void sub_FFF3CC12(void)
{
 sub_FFF3CC04(0);
 return;
}

/* @@ 0xFFF3CC16 sub_FFF3CC16 | 18B | ghidra | callers(0):  */
void sub_FFF3CC16(void)
{
 sub_FFF3CC04(1);
 return;
}

/* @@ 0xFFF3CC1A sub_FFF3CC1A | 18B | ghidra | callers(0):  */
void sub_FFF3CC1A(void)
{
 sub_FFF3CC04(2);
 return;
}

/* @@ 0xFFF3CC1E sub_FFF3CC1E | 18B | ghidra | callers(0):  */
void sub_FFF3CC1E(void)
{
 sub_FFF3CC04(4);
 return;
}

/* @@ 0xFFF3CC22 sub_FFF3CC22 | 9B | ghidra | callers(0):  */
void sub_FFF3CC22(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CC2B sub_FFF3CC2B | 66B | ghidra | callers(0):  */
void sub_FFF3CC2B(uint param_1)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 uVar1 = param_1 & 0xff;
 bVar2 = (&DAT_0000c2e7)[uVar1];
 bVar3 = (&DAT_0000c2ee)[uVar1];
 if (DAT_00003420 == 0) {
  if (bVar3 <= bVar2) {
   (&DAT_0000c2ee)[uVar1] = bVar2 + 1;
  }
 }
 else if (bVar3 <= bVar2) {
  (&DAT_0000c2e7)[uVar1] = bVar3 - 1;
 }
 if (uVar1 < 5) {
  sub_FFF3CA04(uVar1);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CC6D sub_FFF3CC6D | 70B | ghidra | callers(5): sub_FFF3CC71, sub_FFF3CC75, sub_FFF3CC79, sub_FFF3CC7D, sub_FFF3CC81 */
void sub_FFF3CC6D(void)
{
 sub_FFF3CC2B(0);
 return;
}

/* @@ 0xFFF3CC71 sub_FFF3CC71 | 70B | ghidra | callers(0):  */
void sub_FFF3CC71(void)
{
 sub_FFF3CC2B(1);
 return;
}

/* @@ 0xFFF3CC75 sub_FFF3CC75 | 70B | ghidra | callers(0):  */
void sub_FFF3CC75(void)
{
 sub_FFF3CC2B(2);
 return;
}

/* @@ 0xFFF3CC79 sub_FFF3CC79 | 70B | ghidra | callers(0):  */
void sub_FFF3CC79(void)
{
 sub_FFF3CC2B(4);
 return;
}

/* @@ 0xFFF3CC7D sub_FFF3CC7D | 70B | ghidra | callers(0):  */
void sub_FFF3CC7D(void)
{
 sub_FFF3CC2B(5);
 return;
}

/* @@ 0xFFF3CC81 sub_FFF3CC81 | 70B | ghidra | callers(0):  */
void sub_FFF3CC81(void)
{
 sub_FFF3CC2B(6);
 return;
}

/* @@ 0xFFF3CC85 sub_FFF3CC85 | 4B | ghidra | callers(0):  */
void sub_FFF3CC85(void)
{
 sub_FFF17B50();
 return;
}

/* @@ 0xFFF3CC89 sub_FFF3CC89 | 13B | ghidra | callers(0):  */
void sub_FFF3CC89(void)
{
 sub_FFF183D3();
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CC96 sub_FFF3CC96 | 9B | ghidra | callers(0):  */
void sub_FFF3CC96(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF3CC9F sub_FFF3CC9F | 4B | ghidra | callers(0):  */
void sub_FFF3CC9F(void)
{
 sub_FFF18062();
 return;
}

/* @@ 0xFFF3CCA3 sub_FFF3CCA3 | 28B | ghidra | callers(0):  */
void sub_FFF3CCA3(void)
{
 if (DAT_0000c40b == '\x01') {
  sub_FFF1A89B('\x01');
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3CCBF sub_FFF3CCBF | 39B | ghidra | callers(0):  */
void sub_FFF3CCBF(void)
{
 if ((DAT_0000c40c != '\x02') || (DAT_0000c40d != '\0')) {
  DAT_0000c40b = 0;
  sub_FFF1A89B('\0');
 }
 sub_FFF1A79B();
 DAT_0000d5ab = DAT_0000d5ab | 0xc0;
 return;
}

/* @@ 0xFFF3CCE6 sub_FFF3CCE6 | 4B | ghidra | callers(0):  */
void sub_FFF3CCE6(void)
{
 sub_FFF43222();
 return;
}

/* @@ 0xFFF3CCEA sub_FFF3CCEA | 4B | ghidra | callers(0):  */
void sub_FFF3CCEA(void)
{
 sub_FFF18082();
 return;
}

/* @@ 0xFFF3CCEE sub_FFF3CCEE | 9B | ghidra | callers(0):  */
void sub_FFF3CCEE(void)
{
 DAT_0000d5a8 = DAT_0000d5a8 & 0xdf;
 return;
}

/* @@ 0xFFF3CCF7 sub_FFF3CCF7 | 22B | ghidra | callers(0):  */
void sub_FFF3CCF7(void)
{
 DAT_0000da88 = 0;
 DAT_0000370c = 0;
 sub_FFF24F45();
 return;
}

/* @@ 0xFFF3CD0D sub_FFF3CD0D | 4B | ghidra | callers(0):  */
undefined4 sub_FFF3CD0D(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF24386();
 return uVar1;
}

/* @@ 0xFFF3CD11 sub_FFF3CD11 | 4B | ghidra | callers(0):  */
void sub_FFF3CD11(void)
{
 sub_FFF445C9();
 return;
}

/* @@ 0xFFF3CD15 sub_FFF3CD15 | 13B | ghidra | callers(0):  */
void sub_FFF3CD15(void)
{
 sub_FFF59CC2(DAT_0000c343);
 return;
}

/* @@ 0xFFF3CD22 sub_FFF3CD22 | 16B | ghidra | callers(0):  */
void sub_FFF3CD22(void)
{
 sub_FFF5B197(DAT_0000c350);
 sub_FFF54D1B();
 return;
}

/* @@ 0xFFF3CD32 sub_FFF3CD32 | 4B | ghidra | callers(0):  */
void sub_FFF3CD32(void)
{
 sub_FFF54D1B();
 return;
}

/* @@ 0xFFF3CD36 sub_FFF3CD36 | 4B | ghidra | callers(0):  */
void sub_FFF3CD36(void)
{
 sub_FFF4A252();
 return;
}

/* @@ 0xFFF3CD3A sub_FFF3CD3A | 14B | ghidra | callers(0):  */
void sub_FFF3CD3A(void)
{
 sub_FFF2C8DA();
 DAT_0000e6e6 = 1;
 return;
}

/* @@ 0xFFF3CD48 sub_FFF3CD48 | 4B | ghidra | callers(0):  */
void sub_FFF3CD48(void)
{
 sub_FFF544D3();
 return;
}

/* @@ 0xFFF3CD4C sub_FFF3CD4C | 14B | ghidra | callers(0):  */
void sub_FFF3CD4C(void)
{
 sub_FFF2C8DA();
 DAT_0000e6e6 = 1;
 return;
}

/* @@ 0xFFF3CD5A sub_FFF3CD5A | 4B | ghidra | callers(0):  */
void sub_FFF3CD5A(void)
{
 sub_FFF47156();
 return;
}

/* @@ 0xFFF3CD5E sub_FFF3CD5E | 4B | ghidra | callers(0):  */
void sub_FFF3CD5E(void)
{
 sub_FFF4A2BD();
 return;
}

/* @@ 0xFFF3CD62 sub_FFF3CD62 | 46B | ghidra | callers(1): sub_FFF51355 */
void sub_FFF3CD62(void)
{
 sub_FFF517F9(DAT_000036b0);
 return;
}

/* @@ 0xFFF3CD6E sub_FFF3CD6E | 22B | ghidra | callers(0):  */
void sub_FFF3CD6E(void)
{
 sub_FFF5181B(DAT_0000d92b);
 return;
}

/* @@ 0xFFF3CD7A sub_FFF3CD7A | 22B | ghidra | callers(0):  */
void sub_FFF3CD7A(void)
{
 sub_FFF51825(DAT_0000d92c);
 return;
}

/* @@ 0xFFF3CD86 sub_FFF3CD86 | 34B | ghidra | callers(0):  */
void sub_FFF3CD86(void)
{
 sub_FFF5182F(DAT_0000d92d);
 return;
}

/* @@ 0xFFF3CD92 sub_FFF3CD92 | 35B | ghidra | callers(0):  */
void sub_FFF3CD92(void)
{
 sub_FFF51845(DAT_0000d92e);
 return;
}

/* @@ 0xFFF3CD9E sub_FFF3CD9E | 12B | ghidra | callers(0):  */
void sub_FFF3CD9E(void)
{
 sub_FFF287BA(DAT_0000c0d9);
 return;
}

/* @@ 0xFFF3CDAA sub_FFF3CDAA | 44B | ghidra | callers(0):  */
bool sub_FFF3CDAA(void)
{
 int iVar1;
 iVar1 = sub_FFF3CFD6('\x01');
 if (iVar1 != 0) {
  sub_FFF3CFAF();
  sub_FFF3CF8C();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  sub_FFF0F3E5();
 }
 return (DAT_0000aafc & 0x10) == 0;
}

/* @@ 0xFFF3CDAD sub_FFF3CDAD | 41B | ghidra | callers(0):  */
bool sub_FFF3CDAD(void)
{
 int iVar1;
 iVar1 = sub_FFF3CFD6('\0');
 if (iVar1 != 0) {
  sub_FFF3CFAF();
  sub_FFF3CF8C();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  sub_FFF0F3E5();
 }
 return (DAT_0000aafc & 0x10) == 0;
}

/* @@ 0xFFF3CDD6 sub_FFF3CDD6 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF3CDD6(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF3CDEE,200,0);
 return 1;
}

/* @@ 0xFFF3CDEE sub_FFF3CDEE | 37B | ghidra | callers(0):  */
undefined4 sub_FFF3CDEE(void)
{
 undefined1 *puVar1;
 undefined2 *puVar2;
 uint uVar3;
 uVar3 = (uint)DAT_0000d928;
 puVar1 = (&PTR_DAT_fff87280)[uVar3 * 8];
 puVar2 = &DAT_fff87288 + uVar3 * 0x10;
 for (uVar3 = (uint)(byte)(&DAT_fff87284)[uVar3 * 0x20]; uVar3 != 0; uVar3 = uVar3 - 1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
 }
 sub_FFF3D0BA();
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF3CE13 sub_FFF3CE13 | 62B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF3CE13(void)
{
 undefined4 *puVar1;
 undefined1 *puVar2;
 uint uVar3;
 undefined **ppuVar4;
 int iVar5;
 ppuVar4 = &PTR_DAT_fff87280;
 iVar5 = 10;
 do {
  puVar1 = (undefined4 *)*ppuVar4;
  if (puVar1 != (undefined4 *)0x0) {
   uVar3 = (uint)*(byte *)(ppuVar4 + 1);
   if (uVar3 == 1) {
    *(undefined1 *)puVar1 = *(undefined1 *)(ppuVar4 + 2);
   }
   else if (uVar3 == 2) {
    *(undefined2 *)puVar1 = *(undefined2 *)(ppuVar4 + 2);
   }
   else if (uVar3 == 4) {
    *puVar1 = ppuVar4[2];
   }
   else {
    puVar2 = ppuVar4[2];
    for (; uVar3 != 0; uVar3 = uVar3 - 1) {
     *(undefined1 *)puVar1 = *puVar2;
     puVar1 = (undefined4 *)((int)puVar1 + 1);
     puVar2 = puVar2 + 1;
    }
   }
  }
  ppuVar4 = ppuVar4 + 8;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 return;
}

/* @@ 0xFFF3CE51 sub_FFF3CE51 | 27B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3CE51(void)
{
 DAT_0000c31f = 0;
 DAT_0000c2c9 = 0;
 DAT_0000c344 = 0;
 DAT_0000c345 = 0;
 DAT_0000c353 = 0;
 DAT_0000c41e = 0;
 return;
}

/* @@ 0xFFF3CE6C sub_FFF3CE6C | 14B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF3CE6C(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000c468;
 for (iVar2 = 0x50; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF3CE7A sub_FFF3CE7A | 85B | ghidra | callers(1): sub_FFF3CF18 */
uint sub_FFF3CE7A(uint param_1,uint param_2,uint param_3,uint param_4,uint param_5)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uVar1 = param_2 & 0xff;
 uVar2 = param_4 & 0xff;
 uVar4 = param_5 >> 0x18;
 uVar5 = 0;
 if (uVar2 <= uVar1) {
  uVar5 = param_3 & 0xff;
  uVar6 = uVar1 + (1 - uVar2) & 0xff;
  uVar3 = param_1 & 0xff;
  uVar7 = uVar3 - uVar4;
  if (uVar3 < uVar4) {
   uVar7 = 0;
  }
  uVar5 = (uVar6 < uVar5) * uVar6 + (uVar6 >= uVar5) * uVar5 & 0xff;
  uVar7 = uVar7 & 0xff;
  if (((int)uVar3 <= (int)(uVar1 - uVar4)) && (uVar6 = 0, uVar2 <= uVar3 + uVar4 + 1)) {
   uVar6 = uVar3 + uVar4 + (1 - uVar2);
  }
  uVar1 = (uVar7 < uVar5) * uVar7 + (uVar7 >= uVar5) * uVar5 & 0xff;
  uVar6 = uVar6 & 0xff;
  uVar5 = (uVar1 < uVar6) * uVar6 + (uVar1 >= uVar6) * uVar1;
 }
 return uVar5 & 0xff;
}

/* @@ 0xFFF3CECF sub_FFF3CECF | 46B | ghidra | callers(0):  */
void sub_FFF3CECF(void)
{
 char cVar1;
 char cVar2;
 byte bVar3;
 cVar1 = DAT_000036ac;
 if ((cVar1 != -1) && (cVar2 = DAT_000036ac, cVar1 != cVar2)) {
  DAT_000036ac = cVar2;
  sub_FFF3CF18();
  sub_FFF3CF8C();
  sub_FFF0F3E5();
  bVar3 = DAT_0000d5ab;
  DAT_0000d5ab = bVar3 | 0x10;
 }
 return;
}

/* @@ 0xFFF3CEFD sub_FFF3CEFD | 27B | ghidra | callers(1): sub_FFF28C7C */
undefined4 sub_FFF3CEFD(void)
{
 undefined4 in_R1;
 undefined4 uVar1;
 if (((DAT_0000d3be & 0x80) == 0) || (DAT_0000c0d9 != 0x20)) {
  return in_R1;
 }
 uVar1 = sub_FFF3BF6F();
 return uVar1;
}

/* @@ 0xFFF3CF18 sub_FFF3CF18 | 116B | ghidra | callers(2): sub_FFF3B037, sub_FFF3F511 */
void sub_FFF3CF18(void)
{
 bool bVar1;
 uint uVar2;
 int iVar3;
 uint3 in_stack_fffffff1;
 iVar3 = (uint)DAT_000036ac * 4;
 DAT_0000d925 = (&LAB_fff9ca4e)[DAT_000036ac];
 uVar2 = (uint)DAT_0000d925;
 DAT_0000d926 = 1;
 bVar1 = (byte)*(undefined2 *)(&DAT_0000c468 + iVar3) < uVar2;
 DAT_0000d923 = bVar1 * (byte)*(undefined2 *)(&DAT_0000c468 + iVar3) + !bVar1 * DAT_0000d925;
 DAT_0000d924 = (byte)*(undefined2 *)(&DAT_0000c46a + iVar3);
 uVar2 = sub_FFF3CE7A((uint)DAT_0000d923,uVar2,(uint)DAT_0000d924,1,(uint)in_stack_fffffff1);
 DAT_0000d924 = (byte)uVar2;
 DAT_0000d927 = sub_FFF1AC8D(DAT_000036ac,'\0',"");
 return;
}

/* @@ 0xFFF3CF8C sub_FFF3CF8C | 35B | ghidra | callers(3): sub_FFF3B037, sub_FFF3CDAA, sub_FFF3F511 */
void sub_FFF3CF8C(void)
{
 DAT_0000d928 = sub_FFF1AC8D(DAT_000036ac,DAT_0000d923,"");
 return;
}

/* @@ 0xFFF3CFAF sub_FFF3CFAF | 39B | ghidra | callers(1): sub_FFF3CDAA */
void sub_FFF3CFAF(void)
{
 uint uVar1;
 uVar1 = (uint)DAT_000036ac;
 *(ushort *)(&DAT_0000c468 + uVar1 * 4) = (ushort)DAT_0000d923;
 *(ushort *)(&DAT_0000c46a + uVar1 * 4) = (ushort)DAT_0000d924;
 return;
}

/* @@ 0xFFF3CFD6 sub_FFF3CFD6 | 104B | ghidra | callers(1): sub_FFF3CDAA */
int sub_FFF3CFD6(char param_1)
{
 undefined1 uVar1;
 undefined1 uVar2;
 int iVar3;
 uint uVar4;
 uVar2 = DAT_0000d924;
 uVar1 = DAT_0000d923;
 uVar4 = (uint)DAT_0000d928;
 do {
  if (param_1 == '\0') {
   iVar3 = sub_FFF3D08A('\0');
  }
  else {
   iVar3 = sub_FFF3D03E('\0');
  }
  if (iVar3 == 0) {
   DAT_0000d923 = uVar1;
   DAT_0000d924 = uVar2;
   return 0;
  }
  if (param_1 == '\0') {
   uVar4 = uVar4 - 1;
  }
  else {
   uVar4 = uVar4 + 1;
  }
  uVar4 = uVar4 & 0xff;
 } while (((&DAT_fff87286)[uVar4 * 0x20] == '\x01') && (DAT_0000e9df == '\0'));
 return iVar3;
}

/* @@ 0xFFF3D03E sub_FFF3D03E | 76B | ghidra | callers(1): sub_FFF3CFD6 */
undefined4 sub_FFF3D03E(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (DAT_0000d923 < DAT_0000d925) {
  DAT_0000d923 = DAT_0000d923 + 1;
  if (((byte)((DAT_0000d924 + DAT_0000d926) - 1) < (byte)(DAT_0000d923 + param_1)) &&
   (DAT_0000d924 < (byte)((DAT_0000d925 + 1) - DAT_0000d926))) {
   DAT_0000d924 = DAT_0000d924 + 1;
  }
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3D08A sub_FFF3D08A | 48B | ghidra | callers(1): sub_FFF3CFD6 */
undefined4 sub_FFF3D08A(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (DAT_0000d923 != 0) {
  DAT_0000d923 = DAT_0000d923 - 1;
  if ((DAT_0000d923 < (byte)(param_1 + DAT_0000d924)) && (DAT_0000d924 != '\0')) {
   DAT_0000d924 = DAT_0000d924 + -1;
  }
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3D0BA sub_FFF3D0BA | 8B | ghidra | callers(2): sub_FFF0FC3C, sub_FFF3CDEE */
void sub_FFF3D0BA(void)
{
 (*(code *)(&PTR_sub_FFF3CB75_fff87294)[(uint)DAT_0000d928 * 8])();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF3D0C2 sub_FFF3D0C2 | 25B | ghidra | callers(3): sub_FFF0855F, sub_FFF0871A, sub_FFF08D70 */
void sub_FFF3D0C2(uint param_1)
{
 (*(code *)(&PTR_sub_FFF3CB75_fff87294)[(param_1 & 0xff) * 8])();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF3D0DB sub_FFF3D0DB | 20B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3D0DB(void)
{
 if ((DAT_0000af1c & 1) == 0) {
  DAT_0000c2c6 = 0;
 }
 return;
}

/* @@ 0xFFF3D0EF sub_FFF3D0EF | 1B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3D0EF(void)
{
 return;
}

/* @@ 0xFFF3D0F0 sub_FFF3D0F0 | 162B | ghidra | callers(7): sub_FFF08385, sub_FFF083D1, sub_FFF2076D, sub_FFF20979, sub_FFF3D39D */
void sub_FFF3D0F0(void)
{
 byte bVar1;
 char cVar2;
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return;
 }
 if ((((DAT_000036b2 != '\0') || (DAT_000036b3 != '\0')) || (DAT_000036b4 != '\0')) ||
  ((DAT_0000042e & 1) != 0)) {
  DAT_000036d9 = ((&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 0x80) != 0;
  DAT_000036da = (DAT_0000d3be & 0x80) != 0;
  DAT_000036d8 = (&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf;
  DAT_000036e3 = 1;
  return;
 }
 DAT_000036e0 = DAT_0000c3e9;
 DAT_000036e2 = DAT_0000c3eb;
 DAT_000036e1 = DAT_0000c3ea;
 DAT_000036df = DAT_0000c3ec;
 bVar1 = DAT_000036da;
 if (DAT_000036e3 == '\0') {
  bVar1 = DAT_0000d3be & 0x80;
 }
 if (bVar1 == 0) {
  DAT_000036b3 = 2;
  sub_FFF3D192();
 }
 else {
  DAT_000036b3 = 1;
 }
 DAT_000036e3 = 0;
 return;
}

/* @@ 0xFFF3D192 sub_FFF3D192 | 105B | ghidra | callers(1): sub_FFF3D0F0 */
void sub_FFF3D192(void)
{
 uint uVar1;
 undefined1 *puVar2;
 char cVar3;
 if (DAT_000036e3 == '\0') {
  uVar1 = (byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf;
  cVar3 = ((&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 0x80) != 0;
 }
 else {
  uVar1 = (uint)DAT_000036d8;
  cVar3 = DAT_000036d9;
 }
 DAT_000036d0 = (&LAB_fff9ca64)[uVar1];
 puVar2 = &DAT_000036d1;
 if ((((uVar1 == 0) || (uVar1 == 1)) || (uVar1 == 6)) || (uVar1 == 7)) {
  if (cVar3 == '\0') goto LAB_fff3d1f7;
  DAT_000036d1 = 9;
 }
 else {
  if ((uVar1 != 3) && (uVar1 != 5)) goto LAB_fff3d1f7;
  DAT_000036d1 = 0xb;
 }
 puVar2 = &DAT_000036d2;
LAB_fff3d1f7:
 *puVar2 = 0xff;
 return;
}

/* @@ 0xFFF3D1FB sub_FFF3D1FB | 56B | ghidra | callers(2): sub_FFF210FB, sub_FFF3D39D */
void sub_FFF3D1FB(void)
{
 DAT_000036e2 = DAT_0000c3eb;
 DAT_000036e1 = DAT_0000c3ea;
 DAT_000036df = DAT_0000c3ec;
 DAT_000036e0 = DAT_0000c3e9;
 DAT_0000d93f = 0;
 if ((DAT_0000d3be & 0x80) == 0) {
  DAT_000036b2 = 2;
  sub_FFF3D28B(DAT_0000c3e9);
  return;
 }
 DAT_000036b2 = 1;
 return;
}

/* @@ 0xFFF3D233 sub_FFF3D233 | 88B | ghidra | callers(2): sub_FFF3D28B, sub_FFF3DB72 */
void sub_FFF3D233(int *param_1)
{
 int iVar1;
 if (DAT_0000c3e7 != '\0') {
  *(undefined1 *)*param_1 = 0x9c;
  *param_1 = *param_1 + 1;
  iVar1 = sub_FFF3579A();
  if (9 < iVar1) {
   *(undefined1 *)*param_1 = 0x3d;
   *param_1 = *param_1 + 1;
  }
  *(undefined *)*param_1 = (&DAT_fff9ca74)[iVar1];
  iVar1 = *param_1;
  *param_1 = iVar1 + 1;
  *(undefined1 *)(iVar1 + 1) = 0x11;
  iVar1 = *param_1;
  *param_1 = iVar1 + 1;
  *(undefined1 *)(iVar1 + 1) = 0xc2;
  *param_1 = *param_1 + 1;
 }
 return;
}

/* @@ 0xFFF3D28B sub_FFF3D28B | 274B | ghidra | callers(2): sub_FFF3D1FB, sub_FFF3DAA5 */
void sub_FFF3D28B(char param_1)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 undefined1 *puVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 byte *pbVar7;
 undefined1 *local_1c;
 byte abStack_18 [8];
 undefined1 uStack_10;
 byte local_f;
 byte local_e;
 byte local_d;
 byte local_c [8];
 local_1c = &DAT_000036be;
 sub_FFF3D233((int *)&local_1c);
 uVar3 = sub_FFF3F77E();
 sub_FFF1AA0A((int)abStack_18,uVar3,5);
 sub_FFF1AA71(&uStack_10,abStack_18,5);
 uVar3 = (uint)local_f;
 puVar4 = local_1c + 1;
 if (param_1 == '\0') {
  puVar5 = puVar4;
  if (uVar3 != 0) {
   *local_1c = (&DAT_fff9ca74)[uVar3];
   puVar5 = local_1c + 2;
   local_1c = puVar4;
  }
  if ((local_e != 0) || (puVar6 = puVar5, uVar3 != 0)) {
   *local_1c = (&DAT_fff9ca74)[local_e];
   puVar6 = puVar5 + 1;
   local_1c = puVar5;
  }
 }
 else {
  puVar6 = puVar4;
  if (uVar3 != 0) {
   *local_1c = (&DAT_fff9ca86)[uVar3];
   puVar6 = local_1c + 2;
   local_1c = puVar4;
  }
  uVar2 = (uint)local_e;
  puVar4 = puVar6;
  if (uVar2 != 0) {
   *local_1c = (&DAT_fff9ca7d)[uVar2];
   puVar4 = puVar6 + 1;
   local_1c = puVar6;
  }
  puVar6 = puVar4;
  if ((local_d == 0) && (uVar2 != 0 || uVar3 != 0)) goto LAB_fff3d34d;
 }
 *local_1c = (&DAT_fff9ca74)[local_d];
 puVar4 = puVar6 + 1;
 local_1c = puVar6;
LAB_fff3d34d:
 *local_1c = 0x39;
 uVar3 = 4;
 if ((DAT_0000c0cf & 0x40) != 0) {
  uVar3 = 5;
 }
 pbVar7 = local_c + uVar3;
 do {
  bVar1 = *pbVar7;
  pbVar7 = pbVar7 + -1;
  if (bVar1 != 0) break;
  uVar3 = uVar3 - 1 & 0xff;
 } while (uVar3 != 0);
 pbVar7 = local_c;
 uVar3 = uVar3 + 1;
 local_1c = puVar4;
 do {
  bVar1 = *pbVar7;
  pbVar7 = pbVar7 + 1;
  uVar3 = uVar3 - 1 & 0xff;
  puVar4 = local_1c + 1;
  *local_1c = (&DAT_fff9ca74)[bVar1];
  local_1c = puVar4;
 } while (uVar3 != 0);
 *puVar4 = 0x3a;
 return;
}

/* @@ 0xFFF3D39D sub_FFF3D39D | 6B | ghidra | callers(1): sub_FFF210FB */
void sub_FFF3D39D(void)
{
 sub_FFF3D1FB();
 sub_FFF3D0F0();
 return;
}

/* @@ 0xFFF3D3A3 sub_FFF3D3A3 | 18B | ghidra | callers(1): sub_FFF3D3B5 */
byte sub_FFF3D3A3(byte param_1)
{
 if ((0x60 < param_1) && (param_1 < 0x7b)) {
  param_1 = param_1 - 0x20;
 }
 return param_1;
}

/* @@ 0xFFF3D3B5 sub_FFF3D3B5 | 94B | ghidra | callers(2): sub_FFF3D413, sub_FFF3DAA5 */
undefined1 sub_FFF3D3B5(byte param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = sub_FFF3D3A3(param_1);
 if ((bVar1 < 0x30) || (0x39 < bVar1)) {
  if ((bVar1 < 0x41) || (0x5a < bVar1)) {
   bVar2 = 0x49;
   if (bVar1 == 0x20) {
    bVar2 = 0x48;
   }
  }
  else if (DAT_000036e1 == '\0') {
   bVar2 = bVar1 - 0x2d;
  }
  else {
   bVar2 = bVar1 - 0x13;
  }
 }
 else {
  bVar2 = bVar1 - 0x30;
  if (DAT_000036e0 == '\0') {
   bVar2 = bVar1 - 0x26;
  }
 }
 return (&DAT_fff9ca94)[bVar2];
}

/* @@ 0xFFF3D413 sub_FFF3D413 | 85B | ghidra | callers(2): sub_FFF3D468, sub_FFF3DB72 */
uint sub_FFF3D413(int param_1,byte *param_2,byte param_3,undefined1 param_4)
{
 undefined1 uVar1;
 byte bVar2;
 byte bVar3;
 uint uVar4;
 int iVar5;
 uVar4 = 0;
 iVar5 = 0;
 bVar3 = 0;
 while( true ) {
  uVar4 = uVar4 & 0xff;
  if ((int)(uint)param_3 <= iVar5) break;
  bVar2 = *param_2;
  if (bVar2 == 0x2f) {
   bVar2 = 0x20;
  }
  if (((iVar5 < 1) || (bVar2 != 0x20)) || (bVar3 != 0x20)) {
   uVar1 = sub_FFF3D3B5(bVar2);
   *(undefined1 *)(param_1 + uVar4) = uVar1;
   uVar4 = uVar4 + 1;
  }
  iVar5 = iVar5 + 1;
  param_2 = param_2 + 1;
  bVar3 = bVar2;
 }
 if ((uVar4 != 0) && (((undefined1 *)(param_1 + uVar4))[-1] == -0x42)) {
  uVar4 = uVar4 - 1;
 }
 *(undefined1 *)(param_1 + (uVar4 & 0xff)) = param_4;
 return uVar4 & 0xff;
}

/* @@ 0xFFF3D468 sub_FFF3D468 | 19B | ghidra | callers(1): sub_FFF3D47B */
undefined4 sub_FFF3D468(byte *param_1,byte param_2)
{
 undefined4 uVar1;
 uVar1 = sub_FFF3D413(0x36b5,param_1,param_2,0xbf);
 return uVar1;
}

/* @@ 0xFFF3D47B sub_FFF3D47B | 49B | ghidra | callers(1): sub_FFF3D613 */
bool sub_FFF3D47B(byte *param_1,byte param_2)
{
 int iVar1;
 DAT_000036e0 = DAT_0000c3e9;
 DAT_000036e2 = DAT_0000c3eb;
 DAT_000036e1 = DAT_0000c3ea;
 DAT_000036df = DAT_0000c3ec;
 iVar1 = sub_FFF3D468(param_1,param_2);
 if (iVar1 != 0) {
  DAT_000036b4 = 2;
 }
 return iVar1 != 0;
}

/* @@ 0xFFF3D4AC sub_FFF3D4AC | 174B | ghidra | callers(1): sub_FFF43DFA */
undefined4 sub_FFF3D4AC(byte *param_1,undefined1 *param_2,char param_3)
{
 undefined1 *puVar1;
 int iVar2;
 undefined4 uVar3;
 uVar3 = 1;
 if (((((DAT_0000c3e5 == '\x02') || ((DAT_0000c3e5 == '\x01' && (DAT_0000da75 != '\0')))) &&
   (DAT_0000c3ec != '\0')) &&
   ((((*param_1 & 7) != 1 && ((*param_1 & 7) != 2)) && (DAT_0000d93d == '\0')))) &&
  (((DAT_0000d933 == '\0' && (DAT_0000d930 == '\0')) &&
   ((param_3 != '\0' &&
   ((iVar2 = sub_FFF3DBB2(), iVar2 == 0 && (iVar2 = sub_FFF19861(), iVar2 == 0)))))))) {
  DAT_0000d931._1_1_ = 1;
  puVar1 = &DAT_0000d934;
  DAT_0000da57._0_1_ = 0;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = *param_2;
   puVar1 = puVar1 + 1;
   param_2 = param_2 + 1;
  }
 }
 iVar2 = sub_FFF3DA5F();
 if ((iVar2 != 0) && ((((*param_1 & 7) == 1 || ((*param_1 & 7) == 2)) || (DAT_0000d93d != '\0'))))
 {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF3D55A sub_FFF3D55A | 49B | ghidra | callers(2): sub_FFF56CAC, sub_FFF56CE8 */
void sub_FFF3D55A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 if ((DAT_0000c3e6 != '\0') && (DAT_0000c3ec != '\0')) {
  DAT_0000d933 = 1;
  puVar1 = &DAT_0000d934;
  DAT_0000da57._0_1_ = 0;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = *param_1;
   puVar1 = puVar1 + 1;
   param_1 = param_1 + 1;
  }
 }
 return;
}

/* @@ 0xFFF3D58B sub_FFF3D58B | 136B | ghidra | callers(1): sub_FFF3D613 */
void sub_FFF3D58B(void)
{
 byte bVar2;
 int iVar1;
 bVar2 = sub_FFF4DCA1();
 if (bVar2 == 8) {
  iVar1 = sub_FFF36DD6();
  if (iVar1 == 0) {
   if (((DAT_0000d930 == '\0') && ((DAT_0000da85 & 0x10) != 0)) &&
    (iVar1 = sub_FFF6631E(), iVar1 != 0)) {
    DAT_0000d931._0_1_ = 1;
    DAT_0000d930 = 1;
    DAT_0000da76 = 0x32;
    return;
   }
   if (DAT_0000d930 == '\0') {
    return;
   }
   if ((DAT_0000da85 & 0x10) != 0) {
    if (DAT_0000d931._0_1_ != '\0') {
     DAT_0000d931._0_1_ = 1;
     DAT_0000da76 = 0x32;
     return;
    }
    iVar1 = sub_FFF6631E();
    if (iVar1 != 0) {
     DAT_0000d931._0_1_ = 1;
     DAT_0000da76 = 0x32;
     return;
    }
   }
   DAT_0000d931._0_1_ = '\0';
   if ((DAT_0000e9e2 & 0x80) != 0) {
    DAT_0000d931._0_1_ = 0;
    DAT_0000da76 = 0x32;
    return;
   }
  }
  if (DAT_0000da76 != '\0') {
   return;
  }
 }
 DAT_0000d930 = 0;
 return;
}

