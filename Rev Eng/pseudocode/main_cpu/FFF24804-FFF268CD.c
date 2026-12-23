/* @@ 0xFFF24804 sub_FFF24804 | 300B | ghidra | callers(1): sub_FFF246FB */
void sub_FFF24804(void)
{
 char cVar1;
 uint uVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 uint uVar6;
 char cVar7;
 byte bVar8;
 undefined1 *local_20;
 undefined1 *local_1c;
 bVar8 = 0;
 do {
  if ((DAT_0000d5ab & 1) == 0) {
   cVar7 = '\0';
   DAT_0000b980 = DAT_0000b980 & 0xef;
LAB_fff24859:
   DAT_0000aef7 = '\0';
   bVar8 = 3;
   cVar1 = DAT_0000aef7;
  }
  else if ((DAT_0000b980 & 0x10) == 0) {
   cVar7 = DAT_0000aef7;
   if ((((DAT_0000aef7 == '\0') || (DAT_0000aef7 == '\x01')) || (DAT_0000aef7 == '\x02')) ||
    ((DAT_0000aef7 == '\x03' || (DAT_0000aef7 == '\x04')))) {
    cVar1 = DAT_0000aef7 + '\x01';
   }
   else {
    if (DAT_0000aef7 == '\x05') {
     DAT_0000d5ab = DAT_0000d5ab & 0xfe;
     goto LAB_fff24859;
    }
    cVar7 = '\0';
    DAT_0000aef7 = '\0';
    cVar1 = DAT_0000aef7;
   }
  }
  else {
   cVar7 = '\0';
   DAT_0000b980 = DAT_0000b980 & 0xef;
   cVar1 = DAT_0000aef7;
  }
  DAT_0000aef7 = cVar1;
  if (cVar7 == '\x01') {
   local_1c = &DAT_0000b5d1;
   local_20 = &DAT_0000b1f9;
   iVar5 = 0x109;
  }
  else if (cVar7 == '\x02') {
   local_1c = &DAT_0000b6da;
   local_20 = &DAT_0000b302;
   iVar5 = 0x138;
  }
  else if (cVar7 == '\x03') {
   local_1c = &DAT_0000b812;
   local_20 = &DAT_0000b43a;
   iVar5 = 0x12a;
  }
  else if (cVar7 == '\x04') {
   local_1c = &DAT_0000b93c;
   local_20 = &DAT_0000b564;
   iVar5 = 0x39;
  }
  else if (cVar7 == '\x05') {
   local_1c = &DAT_0000b975;
   local_20 = &DAT_0000b59d;
   iVar5 = 0xb;
  }
  else {
   local_1c = &DAT_0000b5c8;
   local_20 = &DAT_0000b1f0;
   iVar5 = 9;
  }
  uVar2 = sub_FFF1AC14(&local_1c,&local_20,iVar5);
  uVar6 = uVar2 & 0xffff;
  if (uVar6 != 0) {
   puVar3 = local_1c;
   puVar4 = local_20;
   for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    *puVar3 = *puVar4;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
   }
   sub_FFF24968((uint)(local_1c + -0xb5c8) & 0xffff,local_1c,(ushort)uVar2);
   if ((cVar7 != '\0') && (cVar7 != '\x05')) {
    DAT_0000b59d = DAT_0000b59d + '\x01';
   }
   bVar8 = 3;
  }
  bVar8 = bVar8 + 1;
  if (2 < bVar8) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF24930 sub_FFF24930 | 37B | ghidra | callers(1): sub_FFF246FB */
void sub_FFF24930(void)
{
 byte abStack_14 [17];
 undefined1 local_3;
 undefined1 local_2;
 DAT_0000b980 = DAT_0000b980 & 0xf7;
 sub_FFF1CC1A(abStack_14);
 local_3 = 0xd;
 local_2 = 10;
 sub_FFF24968(0x3b8,abStack_14,0x13);
 return;
}

/* @@ 0xFFF24955 sub_FFF24955 | 19B | ghidra | callers(0):  */
void sub_FFF24955(undefined1 param_1)
{
 byte bVar1;
 DAT_0000ab3b = param_1;
 DAT_0000341a = 1;
 DAT_0000341c = 0;
 DAT_0000b980 = DAT_0000b980 | 2;
 bVar1 = DAT_000870dc;
 DAT_000870dc = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 0x10;
 bVar1 = DAT_0008824a;
 DAT_0008824a = bVar1 | 0x80;
 DAT_0008824b = 0xfe;
 DAT_0000aef6 = 0xfe;
 return;
}

/* @@ 0xFFF24968 sub_FFF24968 | 98B | ghidra | callers(4): sub_FFF247A4, sub_FFF247C8, sub_FFF24804, sub_FFF24930 */
void sub_FFF24968(undefined4 param_1,undefined1 *param_2,ushort param_3)
{
 byte bVar1;
 undefined1 *puVar2;
 uint uVar3;
 DAT_0000ab3b = (undefined1)((uint)param_1 >> 8);
 puVar2 = &DAT_0000ab3d;
 DAT_0000ab3c = (undefined1)param_1;
 for (uVar3 = (uint)param_3; uVar3 != 0; uVar3 = uVar3 - 1) {
  *puVar2 = *param_2;
  puVar2 = puVar2 + 1;
  param_2 = param_2 + 1;
 }
 DAT_0000341a = param_3 + 2;
 DAT_0000341c = 0;
 DAT_0000b980 = DAT_0000b980 | 2;
 bVar1 = DAT_000870dc;
 DAT_000870dc = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 0x10;
 bVar1 = DAT_0008824a;
 DAT_0008824a = bVar1 | 0x80;
 DAT_0008824b = 0xfe;
 DAT_0000aef6 = 0xfe;
 return;
}

/* @@ 0xFFF249CA isr_vec_220 | 104B | ghidra | callers(1): ? */
void isr_vec_220(void)
{
 byte bVar1;
 if (DAT_0000aef6 == -3) {
  DAT_0000b980 = DAT_0000b980 & 0xfd;
  bVar1 = DAT_0008824a;
  DAT_0008824a = bVar1 & 0x7f;
  bVar1 = DAT_000870dc;
  DAT_000870dc = bVar1 & 0xfe;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0xef;
  return;
 }
 if ((uint)DAT_0000341c == (uint)DAT_0000341a) {
  bVar1 = 0xfd;
 }
 else {
  bVar1 = (&DAT_0000ab3b)[DAT_0000341c];
  if ((bVar1 < 0xfd) || (bVar1 = bVar1 & 0xf, DAT_0000aef6 == -1)) {
   DAT_0000341c = DAT_0000341c + 1;
  }
  else {
   bVar1 = 0xff;
  }
 }
 DAT_0008824b = bVar1;
 DAT_0000aef6 = bVar1;
 return;
}

/* @@ 0xFFF24A32 isr_vec_218 | 365B | ghidra | callers(1): ? */
void isr_vec_218(void)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 byte bVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 uint uVar7;
 bVar4 = DAT_0008824d;
 bVar2 = DAT_0008824c;
 bVar3 = DAT_0008824c;
 if ((bVar3 & 0x38) != 0) {
  bVar3 = DAT_0008824c;
  DAT_0008824c = bVar3 & 199;
  do {
   bVar3 = DAT_0008824c;
  } while ((bVar3 & 0x38) != 0);
 }
 if ((bVar2 & 0x38) == 0) {
  if (bVar4 == 0xfe) {
   DAT_0000aef5 = 1;
   DAT_0000b980 = DAT_0000b980 & 0xfe;
   return;
  }
  if (bVar4 == 0xfd) {
   if ((1 < DAT_0000aef5) && ((DAT_0000b980 & 1) == 0)) {
    uVar1 = (uint)DAT_0000ab1a;
    if (uVar1 == 0xf0) {
     DAT_0000b980 = DAT_0000b980 & 0x7f | 0x60;
     sub_FFF1CBC5();
    }
    else if (uVar1 == 0xf1) {
     DAT_0000b980 = DAT_0000b980 & 0x7f;
    }
    else {
     if (0x1f < uVar1) {
      DAT_0000aef5 = 0;
      return;
     }
     uVar7 = DAT_0000aef5 - 2 & 0xff;
     if (uVar7 == 0) {
      DAT_0000aef5 = 0;
      return;
     }
     if (0x1f < ((uVar1 + uVar7) - 1 & 0xff)) {
      DAT_0000aef5 = 0;
      return;
     }
     puVar5 = &DAT_0000b5a8 + uVar1;
     puVar6 = &DAT_0000ab1b;
     for (; uVar7 != 0; uVar7 = uVar7 - 1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
     DAT_0000b980 = DAT_0000b980 | 4;
    }
    DAT_0000aef8 = 1;
    DAT_0000aef5 = 0;
    return;
   }
  }
  else if (bVar4 == 0xff) {
   if (DAT_0000aef5 == 0) {
    return;
   }
   if ((DAT_0000b980 & 1) == 0) {
    DAT_0000b980 = DAT_0000b980 | 1;
    return;
   }
  }
  else {
   if (DAT_0000aef5 == 0) {
    return;
   }
   if (DAT_0000aef5 < 0x22) {
    if ((DAT_0000b980 & 1) == 0) {
     DAT_0000aef5 = DAT_0000aef5 + 1;
     (&DAT_0000ab18)[DAT_0000aef5] = bVar4;
     return;
    }
    if ((0xc < bVar4) && (bVar4 < 0x10)) {
     DAT_0000aef5 = DAT_0000aef5 + 1;
     DAT_0000b980 = DAT_0000b980 & 0xfe;
     (&DAT_0000ab18)[DAT_0000aef5] = bVar4 - 0x10;
     return;
    }
   }
  }
 }
 DAT_0000aef5 = 0;
 return;
}

/* @@ 0xFFF24B9F sub_FFF24B9F | 414B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF24B9F(void)
{
 byte bVar2;
 char cVar3;
 int iVar1;
 bool bVar4;
 bVar4 = (DAT_0000aef9 & 0x80) == 0;
 bVar2 = 0x42;
 if (bVar4) {
  bVar2 = 0x22;
 }
 if (bVar2 <= (byte)DAT_0000da45) {
  if (bVar4) {
   DAT_0000aef9 = DAT_0000aef9 | 0x80;
  }
  else {
   DAT_0000aef9 = DAT_0000aef9 & 0x7f;
  }
  DAT_0000da45._1_1_ = 0;
  iVar1 = sub_FFF24D59();
  if (iVar1 != 0) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 bVar2 = 0x32;
 if ((DAT_0000a81b & 0x40) != 0) {
  bVar2 = 0x55;
 }
 if (bVar2 <= (byte)DAT_0000da47) {
  DAT_0000a81b = (DAT_0000a81b ^ 0x80) & 0xbf;
  DAT_0000da47._1_1_ = 0;
  if (((((DAT_0000d5a9 & 0x40) != 0) || (DAT_0000d929 != '\0')) || (bVar4 = sub_FFF24E4C(), bVar4)
    ) || (cVar3 = sub_FFF05B29(), cVar3 != '\0')) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 bVar2 = sub_FFF4DCA1();
 if (bVar2 == 8) {
  if ((DAT_0000af04 != '\0') && (0x7c < DAT_0000da3b._0_1_)) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_0000af04 = '\0';
  }
  bVar4 = sub_FFF45434();
  if (bVar4) {
   if (DAT_0000af03 != '\0') goto LAB_fff24c96;
   DAT_0000af04 = '\x01';
   DAT_0000da3b._0_1_ = 0;
   DAT_0000af03 = '\x01';
  }
  else {
   if (DAT_0000af03 == '\0') goto LAB_fff24c96;
   DAT_0000af03 = '\0';
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else {
  DAT_0000af03 = '\0';
  DAT_0000af04 = '\0';
 }
LAB_fff24c96:
 cVar3 = sub_FFF0C17D();
 if ((cVar3 != '\0') && (0x31 < DAT_0000da47._0_1_)) {
  DAT_0000da47._0_1_ = 0;
  DAT_00008ac7 = DAT_00008ac7 + 1;
  if (3 < DAT_00008ac7) {
   DAT_00008ac7 = 0;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 if ((((DAT_0000c34c == '\x01') && (DAT_0000dd29 == '\x01')) && (DAT_0000dd28 == '\0')) &&
  (DAT_0000da42 == '\0')) {
  DAT_0000da42 = -0x51;
  DAT_0000af01 = DAT_0000af01 + 1;
  if (3 < DAT_0000af01) {
   DAT_0000af01 = 0;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 iVar1 = sub_FFF2616C();
 if (iVar1 != 0) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 if ((DAT_0000c0d9 == 0x8b) || (DAT_0000c0d9 == 0x8c)) {
  sub_FFF28A97();
 }
 sub_FFF56933();
 return;
}

/* @@ 0xFFF24D3D sub_FFF24D3D | 28B | ghidra | callers(1): sub_FFF4E3C5 */
undefined4 sub_FFF24D3D(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000af03 == '\0') && (DAT_0000af04 == '\0')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF24D59 sub_FFF24D59 | 243B | ghidra | callers(1): sub_FFF24B9F */
undefined4 sub_FFF24D59(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 undefined4 uVar4;
 uVar4 = 0;
 if (((((((((DAT_0000c101 & 0x80) != 0) || ((DAT_0000c101 & 4) != 0)) ||
     (bVar1 = sub_FFF36DC8(), bVar1 != 0)) ||
    ((((DAT_0000d5a8 & 0x80) != 0 || ((DAT_0000d5a8 & 0x40) != 0)) && (DAT_0000d5af != '\0'))))
    || ((DAT_0000c0d9 == 0x17 && (DAT_000008f9 == '\0')))) ||
   ((DAT_0000c0d9 == 0x18 && (bVar3 = sub_FFF3E4C5(), !bVar3)))) ||
   ((((DAT_0000a85e & 0x80) != 0 && ((DAT_0000a85e & 0x20) != 0)) ||
   ((DAT_0000c0d9 == 0x12 && (DAT_00008ce1 != '\0')))))) ||
  ((((((cVar2 = sub_FFF68850(), cVar2 == '\x02' || ((DAT_0000d5aa & 0x20) != 0)) ||
    ((DAT_0000e9e2 & 0x10) != 0)) ||
    (((DAT_0000e9e2 & 0x20) != 0 || (cVar2 = sub_FFF54D60(), cVar2 != '\0')))) ||
   (((DAT_0000e9e3 & 4) != 0 || (((DAT_0000e9e3 & 2) != 0 || (DAT_0000af03 != '\0')))))) ||
   ((bVar3 = sub_FFF5A82B(), bVar3 ||
   ((((cVar2 = sub_FFF437EF(), cVar2 != '\0' ||
     (bVar3 = sub_FFF3BE02((uint)DAT_0000c0d9), bVar3)) || (DAT_0000c0d9 == 0xa3)) ||
    ((DAT_0000c0d9 == 0xa4 || (DAT_0000c0d9 == 0x7e)))))))))) {
  uVar4 = 1;
 }
 return uVar4;
}

/* @@ 0xFFF24E4C sub_FFF24E4C | 15B | ghidra | callers(1): sub_FFF24B9F */
bool sub_FFF24E4C(void)
{
 return DAT_0000c0d9 == 0x24;
}

/* @@ 0xFFF24E5B sub_FFF24E5B | 9B | ghidra | callers(2): sub_FFF24E94, sub_FFF549D4 */
undefined1 sub_FFF24E5B(void)
{
 return DAT_0000af02;
}

/* @@ 0xFFF24E64 sub_FFF24E64 | 9B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF24E94, sub_FFF549D4 */
void sub_FFF24E64(undefined1 param_1)
{
 DAT_0000af02 = param_1;
 return;
}

/* @@ 0xFFF24E6D sub_FFF24E6D | 39B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF24E6D(void)
{
 char cVar1;
 if (DAT_0000c0d9 == 0x77) {
  cVar1 = sub_FFF489D3();
 }
 else {
  if (DAT_0000c0d9 != 0x79) {
   return;
  }
  cVar1 = sub_FFF489DF();
 }
 if (cVar1 != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF24E94 sub_FFF24E94 | 21B | ghidra | callers(2): sub_FFF05D70, sub_FFF549D4 */
void sub_FFF24E94(void)
{
 char cVar1;
 cVar1 = sub_FFF24E5B();
 if (cVar1 != '\0') {
  sub_FFF24E64(0);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF24EA9 sub_FFF24EA9 | 35B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF24EA9(void)
{
 DAT_0000aeff = 0;
 DAT_0000af01 = 0;
 DAT_0000af03 = 0;
 DAT_0000af04 = 0;
 return;
}

/* @@ 0xFFF24ECC sub_FFF24ECC | 9B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF1C175 */
void sub_FFF24ECC(undefined1 param_1)
{
 DAT_0000aeff = param_1;
 return;
}

/* @@ 0xFFF24ED5 sub_FFF24ED5 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF24ED5(void)
{
 DAT_0000aefa = 0;
 return;
}

/* @@ 0xFFF24EDF sub_FFF24EDF | 78B | ghidra | callers(25): sub_FFF0F487, sub_FFF107BA, sub_FFF10B47, sub_FFF1CD23, sub_FFF1F2A9 */
void sub_FFF24EDF(byte param_1,undefined1 param_2)
{
 if ((byte)(&LAB_fff9b692)[(uint)param_1 * 2] <= (byte)(&LAB_fff9b692)[(uint)DAT_0000aefa * 2]) {
  if (param_1 != 5) {
   sub_FFF11A3B();
  }
  DAT_0000da51._0_1_ = 0;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000aefa = param_1;
  DAT_0000af00 = param_2;
 }
 return;
}

/* @@ 0xFFF24F2D sub_FFF24F2D | 24B | ghidra | callers(12): sub_FFF1CD23, sub_FFF20C9D, sub_FFF21368, sub_FFF216C7, sub_FFF243AA */
void sub_FFF24F2D(void)
{
 if (DAT_0000aefa != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000aefa = '\0';
 }
 return;
}

/* @@ 0xFFF24F45 sub_FFF24F45 | 32B | ghidra | callers(2): sub_FFF3CCF7, sub_FFF41F9C */
void sub_FFF24F45(void)
{
 if (((DAT_0000aefa == '\x05') && (0xc < DAT_0000aefc)) && (DAT_0000aefc < 0x17)) {
  sub_FFF24F2D();
  return;
 }
 return;
}

/* @@ 0xFFF24F65 sub_FFF24F65 | 54B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF24F65(void)
{
 if (((DAT_0000aefa != '\0') && (DAT_0000af00 != 0)) && (DAT_0000af00 <= DAT_0000da51._0_1_)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000aefa = '\0';
 }
 sub_FFF11D3E();
 sub_FFF4D63D();
 return;
}

/* @@ 0xFFF24F9B sub_FFF24F9B | 72B | ghidra | callers(4): sub_FFF10C32, sub_FFF20C2A, sub_FFF21368, sub_FFF213F4 */
void sub_FFF24F9B(char param_1)
{
 if (DAT_0000c0d9 == 4) {
  return;
 }
 if (param_1 != '\0') {
  if (param_1 == '\x01') {
   if ((DAT_0000c32a == '\0') && (DAT_0000aefa != '\x01')) {
    return;
   }
  }
  else {
   if (param_1 != '\x02') {
    return;
   }
   if (DAT_0000c32b == '\0') {
    return;
   }
  }
 }
 sub_FFF24EDF(1,100);
 return;
}

/* @@ 0xFFF24FE3 sub_FFF24FE3 | 60B | ghidra | callers(6): sub_FFF1B9B1, sub_FFF1C280, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF24FE3(void)
{
 char cVar1;
 if (((DAT_0000d5ab & 0x10) == 0) || ((DAT_0000d5ab & 1) != 0)) {
  return;
 }
 cVar1 = sub_FFF0C17D();
 if (DAT_00008ac6 == '\x01') {
  cVar1 = '\0';
 }
 DAT_0000d5ab = DAT_0000d5ab & 0xef;
 sub_FFF288CC(cVar1);
 DAT_0000d5ab = DAT_0000d5ab | 1;
 DAT_0000b980 = DAT_0000b980 | 0x10;
 return;
}

/* @@ 0xFFF2501F sub_FFF2501F | 37B | ghidra | callers(34): sub_FFF145D5, sub_FFF14968, sub_FFF14A1F, sub_FFF14BFD, sub_FFF2652E */
void sub_FFF2501F(uint param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 char cVar2;
 undefined1 uVar3;
 puVar1 = sub_FFF1D8B4();
 uVar3 = 0;
 if ((puVar1[1] != 0) && (cVar2 = sub_FFF1D88D(puVar1[1]), (param_1 & 0xff) == (int)cVar2)) {
  uVar3 = puVar1[1];
 }
 *param_2 = uVar3;
 return;
}

/* @@ 0xFFF25044 sub_FFF25044 | 58B | ghidra | callers(19): sub_FFF2509E, sub_FFF2513C, sub_FFF251F8, sub_FFF25349, sub_FFF2649D */
void sub_FFF25044(undefined4 param_1,undefined1 *param_2,undefined1 param_3,char param_4,
        undefined4 param_5)
{
 undefined4 local_14;
 undefined1 *local_10;
 undefined1 local_c;
 undefined1 local_b;
 undefined1 local_a;
 local_b = 0;
 local_a = param_5._2_1_;
 local_14 = param_1;
 local_10 = param_2;
 local_c = param_3;
 sub_FFF1B276(&local_14,param_4);
 if (param_5._0_1_ != '\0') {
  if (param_5._1_1_ != '\0') {
   *local_10 = 0x2e;
   local_10 = local_10 + 1;
  }
  sub_FFF1B276(&local_14,param_5._0_1_);
 }
 return;
}

/* @@ 0xFFF2507E sub_FFF2507E | 32B | ghidra | callers(26): sub_FFF2509E, sub_FFF2513C, sub_FFF251F8, sub_FFF253DE, sub_FFF2571E */
void sub_FFF2507E(undefined4 param_1,undefined4 param_2,undefined1 param_3,char param_4,
        undefined4 param_5)
{
 undefined4 local_c;
 undefined4 local_8;
 undefined1 local_4;
 undefined1 local_3;
 undefined1 local_2;
 local_3 = param_5._0_1_ == '\0';
 local_2 = param_5._1_1_;
 local_c = param_1;
 local_8 = param_2;
 local_4 = param_3;
 sub_FFF1B276(&local_c,param_4);
 return;
}

/* @@ 0xFFF2509E sub_FFF2509E | 158B | ghidra | callers(14): sub_FFF251DA, sub_FFF25296, sub_FFF261D8, sub_FFF26A6F, sub_FFF27052 */
void sub_FFF2509E(undefined1 *param_1,uint param_2,char param_3,char param_4,undefined4 param_5)
{
 char cVar1;
 undefined1 uVar2;
 undefined1 uVar3;
 undefined4 uVar4;
 undefined2 uVar5;
 undefined1 auStack_18 [3];
 undefined1 auStack_15 [5];
 uVar3 = 0xb5;
 sub_FFF1AA0A((int)auStack_18,param_2,5);
 cVar1 = '\b';
 if (param_3 != '\0') {
  cVar1 = '\t';
 }
 if (param_4 == '\0') {
  uVar2 = 2;
  if (param_5._0_1_ != '\0') {
   uVar2 = 6;
  }
  sub_FFF25044(auStack_18,param_1,0,'\x03',CONCAT13(cVar1 + -3,(uint3)CONCAT11(uVar2,uVar3)));
  return;
 }
 if (param_5._0_1_ == '\0') {
  uVar4 = CONCAT22(0x301,CONCAT11(2,uVar3));
  sub_FFF25044(auStack_18,param_1,0,'\x03',uVar4);
  uVar5 = (undefined2)uVar4;
  param_1[7] = 0x2e;
  uVar3 = 2;
 }
 else {
  uVar4 = CONCAT22(0x301,CONCAT11(6,uVar3));
  sub_FFF25044(auStack_18,param_1,0,'\x03',uVar4);
  uVar5 = (undefined2)uVar4;
  param_1[7] = 0x2e;
  uVar3 = 6;
 }
 sub_FFF2507E(auStack_15,param_1 + 8,0,cVar1 + -6,(uint)CONCAT12(uVar3,uVar5));
 return;
}

/* @@ 0xFFF2513C sub_FFF2513C | 158B | ghidra | callers(2): sub_FFF251DA, sub_FFF51E7A */
void sub_FFF2513C(undefined1 *param_1,uint param_2,char param_3,char param_4,undefined4 param_5)
{
 char cVar1;
 undefined1 uVar2;
 undefined1 uVar3;
 undefined4 uVar4;
 undefined2 uVar5;
 undefined1 auStack_18 [3];
 undefined1 auStack_15 [5];
 uVar3 = 0x53;
 sub_FFF1AA0A((int)auStack_18,param_2,5);
 cVar1 = '\b';
 if (param_3 != '\0') {
  cVar1 = '\t';
 }
 if (param_4 == '\0') {
  uVar2 = 2;
  if (param_5._0_1_ != '\0') {
   uVar2 = 6;
  }
  sub_FFF25044(auStack_18,param_1,1,'\x04',CONCAT13(cVar1 + -3,(uint3)CONCAT11(uVar2,uVar3)));
  return;
 }
 if (param_5._0_1_ == '\0') {
  uVar4 = CONCAT22(0x301,CONCAT11(2,uVar3));
  sub_FFF25044(auStack_18,param_1,1,'\x04',uVar4);
  uVar5 = (undefined2)uVar4;
  param_1[8] = 0x2e;
  uVar3 = 2;
 }
 else {
  uVar4 = CONCAT22(0x301,CONCAT11(6,uVar3));
  sub_FFF25044(auStack_18,param_1,1,'\x04',uVar4);
  uVar5 = (undefined2)uVar4;
  param_1[8] = 0x2e;
  uVar3 = 6;
 }
 sub_FFF2507E(auStack_15,param_1 + 9,0,cVar1 + -6,(uint)CONCAT12(uVar3,uVar5));
 return;
}

/* @@ 0xFFF251DA sub_FFF251DA | 30B | ghidra | callers(2): sub_FFF2E6C3, sub_FFF52032 */
void sub_FFF251DA(undefined1 *param_1,uint param_2,char param_3,char param_4,undefined4 param_5)
{
 undefined3 in_stack_fffffffd;
 if (param_2 < 1000000000) {
  sub_FFF2509E(param_1,param_2,param_3,param_4,CONCAT13(param_5._0_1_,in_stack_fffffffd));
  return;
 }
 sub_FFF2513C(param_1,param_2,param_3,param_4,CONCAT13(param_5._0_1_,in_stack_fffffffd));
 return;
}

/* @@ 0xFFF251F8 sub_FFF251F8 | 158B | ghidra | callers(1): sub_FFF52032 */
void sub_FFF251F8(undefined1 *param_1,uint param_2,char param_3,char param_4,undefined4 param_5)
{
 char cVar1;
 undefined1 uVar2;
 undefined1 uVar3;
 undefined4 uVar4;
 undefined2 uVar5;
 undefined1 uStack_18;
 undefined1 auStack_17 [2];
 undefined1 auStack_15 [5];
 uVar3 = 0xf;
 sub_FFF1AA0A((int)&uStack_18,param_2,5);
 cVar1 = '\b';
 if (param_3 != '\0') {
  cVar1 = '\t';
 }
 if (param_4 == '\0') {
  uVar2 = 2;
  if (param_5._0_1_ != '\0') {
   uVar2 = 6;
  }
  sub_FFF25044(auStack_17,param_1,1,'\x02',CONCAT13(cVar1 + -3,(uint3)CONCAT11(uVar2,uVar3)));
  return;
 }
 if (param_5._0_1_ == '\0') {
  uVar4 = CONCAT22(0x301,CONCAT11(2,uVar3));
  sub_FFF25044(auStack_17,param_1,1,'\x02',uVar4);
  uVar5 = (undefined2)uVar4;
  param_1[6] = 0x2e;
  uVar3 = 2;
 }
 else {
  uVar4 = CONCAT22(0x301,CONCAT11(6,uVar3));
  sub_FFF25044(auStack_17,param_1,1,'\x02',uVar4);
  uVar5 = (undefined2)uVar4;
  param_1[6] = 0x2e;
  uVar3 = 6;
 }
 sub_FFF2507E(auStack_15,param_1 + 7,0,cVar1 + -6,(uint)CONCAT12(uVar3,uVar5));
 return;
}

/* @@ 0xFFF25296 sub_FFF25296 | 179B | ghidra | callers(1): sub_FFF2652E | strings: ALT-; WX-  */
void sub_FFF25296(char param_1)
{
 char cVar2;
 char cVar3;
 undefined1 *puVar1;
 int iVar4;
 undefined4 *puVar5;
 uint3 in_stack_fffffff9;
 if (param_1 != '\0') {
  cVar2 = sub_FFF436EB();
  DAT_0000b250 = 1;
  cVar3 = sub_FFF437EF();
  if ((cVar3 == '\0') || ((DAT_0000aef9 & 0x80) == 0)) {
   puVar5 = &aWx;
  }
  else {
   puVar5 = &aAlt;
  }
  DAT_0000b251 = *puVar5;
  DAT_0000b255 = (byte)(cVar2 + 1U) / 10 + 0x30;
  DAT_0000b256 = (byte)(cVar2 + 1U) % 10 + 0x30;
  return;
 }
 DAT_0000b250 = 0;
 puVar1 = &DAT_0000b247;
 for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF2509E(&DAT_0000b247,DAT_0000084c,(DAT_0000c0cf & 0x40) != 0,'\0',(uint)in_stack_fffffff9)
  ;
 }
 return;
}

/* @@ 0xFFF25349 sub_FFF25349 | 88B | ghidra | callers(3): sub_FFF253A1, sub_FFF2571E, sub_FFF2688F */
void sub_FFF25349(undefined1 *param_1,short param_2,char param_3,char param_4)
{
 uint uVar1;
 undefined1 uVar2;
 undefined1 auStack_10 [4];
 uVar1 = (uint)param_2;
 if (uVar1 == 0) {
  *param_1 = 0x20;
 }
 else if ((int)uVar1 < 1) {
  *param_1 = 0x2d;
  uVar1 = -uVar1;
 }
 else {
  *param_1 = 0x2b;
 }
 uVar2 = 0x75;
 sub_FFF1A9E2(auStack_10,uVar1 & 0xffff);
 sub_FFF25044(auStack_10,param_1 + 1,1,'\x01',
       CONCAT13(param_3 + '\x02',CONCAT12(1,CONCAT11(6,uVar2))));
 if (param_4 != '\0') {
  param_1[(byte)(param_3 + 5)] = 0x6b;
 }
 return;
}

/* @@ 0xFFF253A1 sub_FFF253A1 | 61B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF253A1(void)
{
 undefined1 *puVar1;
 char cVar2;
 int iVar3;
 puVar1 = &DAT_0000b21b;
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 cVar2 = sub_FFF2165E();
 if (cVar2 != '\0') {
  DAT_0000b21a = DAT_0000b21a | 1;
  iVar3 = sub_FFF10C0D();
  sub_FFF25349(&DAT_0000b21b,(short)iVar3,(DAT_0000c0cf & 0x40) != 0,'\0');
 }
 return;
}

/* @@ 0xFFF253DE sub_FFF253DE | 292B | ghidra | callers(1): sub_FFF2652E | strings: 1A1B2A2B3A3BC1C2C1C2CALL1CALL2CALL1CALL2 */
void sub_FFF253DE(void)
{
 bool bVar3;
 undefined1 *puVar1;
 uint uVar2;
 char cVar5;
 undefined *puVar4;
 int iVar6;
 undefined2 uVar7;
 char local_10 [4];
 bVar3 = sub_FFF2AF57((uint)DAT_0000d409);
 if (bVar3) {
  DAT_0000b22a = DAT_0000b22a & 0xf9 | 4;
 }
 else {
  bVar3 = sub_FFF2AF85((uint)DAT_0000d409);
  if (bVar3) {
   DAT_0000b22a = DAT_0000b22a & 0xf9 | 2;
  }
 }
 cVar5 = '\x04';
 if ((((DAT_0000d408 & 0x80) == 0) && (cVar5 = '\x03', (DAT_0000d408 & 0x40) == 0)) &&
  (cVar5 = '\x01', (bool)DAT_0000d5ad != ((DAT_0000d408 & 0x20) != 0))) {
  cVar5 = '\x02';
 }
 DAT_0000b22b = DAT_0000b22b & 0x1f | cVar5 << 5;
 puVar1 = &DAT_0000b22c;
 for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000b22b = DAT_0000b22b & 0xf9;
 local_10[0] = sub_FFF2B194();
 uVar2 = (uint)local_10[0];
 if ((DAT_0000d408 & 0x80) != 0) {
  puVar1 = &DAT_0000b22c;
  puVar4 = &DAT_fff9b6b1 + (uVar2 - 0x6a) * 5;
  for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
   *puVar1 = *puVar4;
   puVar1 = puVar1 + 1;
   puVar4 = puVar4 + 1;
  }
  return;
 }
 if ((int)uVar2 < 100) {
  uVar7 = 0x5493;
  uVar2 = sub_FFF1A9C9(uVar2);
  local_10[0] = (char)uVar2;
  DAT_0000b22c = DAT_0000d40a + 'A';
  sub_FFF2507E(local_10,&DAT_0000b22d,1,'\x02',CONCAT22(2,uVar7));
  return;
 }
 if ((int)uVar2 < 0x6c) {
  if (0x69 < (int)uVar2) {
   DAT_0000b22b = DAT_0000b22b & 0xf9 | 2;
  }
 }
 else {
  DAT_0000b22b = DAT_0000b22b & 0xf9 | 4;
 }
 _DAT_0000b22d = *(undefined2 *)(&DAT_fff9b69d + (uVar2 - 100) * 2);
 return;
}

/* @@ 0xFFF25502 sub_FFF25502 | 131B | ghidra | callers(3): sub_FFF25585, sub_FFF276EB, sub_FFF27798 */
void sub_FFF25502(void)
{
 bool bVar1;
 int iVar2;
 byte *in_R15;
 bool bVar3;
 bool bVar4;
 byte local_10;
 bVar3 = (DAT_0000aef9 & 0x80) != 0;
 bVar4 = DAT_0000bf33 == '\0';
 if (((DAT_0000c101 & 0x80) == 0) || (iVar2 = sub_FFF36DD6(), iVar2 != 0)) {
  bVar1 = false;
 }
 else {
  bVar1 = true;
 }
 if ((!bVar1) && (bVar3 = true, (DAT_0000d3be & 0x80) != 0)) {
  bVar4 = false;
 }
 if (bVar3) {
  local_10 = 3;
 }
 else {
  local_10 = 0;
 }
 bVar3 = bVar4;
 if (DAT_0000d407 >> 6 != 2) {
  bVar3 = false;
 }
 if (bVar3) {
  local_10 = local_10 | 4;
 }
 bVar3 = false;
 if (DAT_0000d407 >> 6 == 1) {
  bVar3 = bVar4;
 }
 if (bVar3) {
  local_10 = local_10 | 8;
 }
 *in_R15 = local_10;
 return;
}

/* @@ 0xFFF25585 sub_FFF25585 | 39B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25585(void)
{
 byte local_4;
 sub_FFF25502();
 if ((local_4 & 1) == 0) {
  DAT_0000b245 = DAT_0000b245 & 0xf7;
 }
 else {
  DAT_0000b245 = DAT_0000b245 | 8;
 }
 if ((local_4 & 2) == 0) {
  DAT_0000b245 = DAT_0000b245 & 0xef;
 }
 else {
  DAT_0000b245 = DAT_0000b245 | 0x10;
 }
 if ((local_4 & 4) == 0) {
  DAT_0000b245 = DAT_0000b245 & 0xdf;
 }
 else {
  DAT_0000b245 = DAT_0000b245 | 0x20;
 }
 if ((local_4 & 8) == 0) {
  DAT_0000b245 = DAT_0000b245 & 0xbf;
 }
 else {
  DAT_0000b245 = DAT_0000b245 | 0x40;
 }
 return;
}

/* @@ 0xFFF255AC sub_FFF255AC | 254B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF255AC(char param_1)
{
 bool bVar1;
 bool bVar2;
 byte bVar3;
 char cVar4;
 bool bVar5;
 bool bVar6;
 bool bVar7;
 bVar5 = false;
 bVar6 = false;
 bVar7 = false;
 bVar1 = false;
 bVar2 = false;
 if (((byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf) == 8) {
  if ((DAT_0000e9e3 & 2) == 0) {
   if ((DAT_0000e9e3 & 4) != 0) {
    bVar7 = (DAT_0000aef9 & 0x80) == 0;
   }
  }
  else {
   bVar6 = (DAT_0000aef9 & 0x80) == 0;
  }
 }
 else {
  bVar5 = ((&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 0x80) != 0;
 }
 if (DAT_0000c348 == '\x01') {
  bVar1 = true;
 }
 else if (DAT_0000c348 == '\x02') {
  bVar2 = true;
 }
 if (param_1 != '\0') {
  cVar4 = '\x02';
  if (bVar6) {
   cVar4 = '\x01';
  }
  else if (bVar7) {
   cVar4 = '\0';
  }
  if (bVar1) {
   DAT_0000b21f._0_1_ = DAT_0000b21f._0_1_ & 0x9f | 0x80 | cVar4 << 5 | 0x10;
  }
  else {
   DAT_0000b21f._0_1_ = DAT_0000b21f._0_1_ & 0x8f | 0x80 | cVar4 << 5;
  }
  if (bVar2) {
   DAT_0000b21f._0_1_ = DAT_0000b21f._0_1_ | 8;
  }
  else {
   DAT_0000b21f._0_1_ = DAT_0000b21f._0_1_ & 0xf7;
  }
  return;
 }
 bVar3 = (&DAT_fff9b6c5)[(byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf];
 if (bVar6) {
  bVar3 = 8;
 }
 else if (bVar7) {
  bVar3 = 0;
 }
 bVar3 = (bVar3 & 0x1f) << 2;
 if (bVar1) {
  DAT_0000b243._1_1_ = (byte)DAT_0000b243 & 0x83 | 0x80 | bVar3 | 2;
 }
 else {
  DAT_0000b243._1_1_ = (byte)DAT_0000b243 & 0x81 | 0x80 | bVar3;
 }
 if (bVar2) {
  DAT_0000b243._1_1_ = (byte)DAT_0000b243 | 1;
 }
 else {
  DAT_0000b243._1_1_ = (byte)DAT_0000b243 & 0xfe;
 }
 if (bVar5) {
  DAT_0000b245 = DAT_0000b245 | 0x80;
 }
 else {
  DAT_0000b245 = DAT_0000b245 & 0x7f;
 }
 return;
}

/* @@ 0xFFF256AA sub_FFF256AA | 116B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF256AA(char param_1)
{
 byte bVar1;
 bVar1 = (byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] >> 4;
 if (bVar1 == 0) {
  bVar1 = 1;
  if ((DAT_0000d5eb & 0xf) == 9) {
   bVar1 = 4;
  }
 }
 else if (bVar1 == 1) {
  bVar1 = 2;
 }
 else if (bVar1 == 2) {
  bVar1 = 3;
 }
 else {
  bVar1 = 0;
 }
 if (param_1 == '\0') {
  DAT_0000b241._0_1_ = DAT_0000b241._0_1_ & 0x8f | 0x80 | bVar1 << 4;
  return;
 }
 DAT_0000b21f._0_1_ = DAT_0000b21f._0_1_ & 0xfc | 4 | bVar1 & 3;
 return;
}

/* @@ 0xFFF2571E sub_FFF2571E | 162B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF2571E(void)
{
 int iVar1;
 undefined2 uVar2;
 undefined1 auStack_4 [4];
 if (DAT_0000d602 == '\x02') {
  DAT_0000b1fa = 0x1e;
  DAT_0000b217 = 2;
  uVar2 = 0x575b;
  sub_FFF1A9E2(auStack_4,((uint)DAT_0000d5bc * 100) / 0xff);
  sub_FFF2507E(auStack_4,&DAT_0000b218,0,'\x03',CONCAT22(0x106,uVar2));
  DAT_0000b21b = 0x25;
  return;
 }
 if (DAT_0000d602 == '\x03') {
  DAT_0000b218 = DAT_0000c33b;
  DAT_0000b1fa = 0x1e;
  DAT_0000b217 = 0;
  return;
 }
 if (DAT_0000d602 == '\x04') {
  DAT_0000b1fa = 0x1e;
  DAT_0000b217 = 1;
  iVar1 = sub_FFF10C0D();
  sub_FFF25349(&DAT_0000b218,(short)iVar1,(DAT_0000c0cf & 0x40) != 0,'\x01');
 }
 return;
}

/* @@ 0xFFF257C0 sub_FFF257C0 | 21B | ghidra | callers(1): sub_FFF257F9 */
undefined4 sub_FFF257C0(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00003462 == '\x01') && (DAT_0000346e != '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF257D5 sub_FFF257D5 | 36B | ghidra | callers(1): sub_FFF257F9 */
int sub_FFF257D5(char param_1,uint param_2,byte param_3)
{
 uint uVar1;
 char cVar2;
 uint uVar3;
 uVar1 = param_2 & 0xff;
 cVar2 = '\0';
 if (uVar1 != 0) {
  uVar3 = ((int)param_1 + uVar1 & 0xff) * (uint)param_3 + (uVar1 >> 1);
  if (uVar1 != 0) {
   uVar3 = uVar3 / uVar1;
  }
  cVar2 = (char)uVar3 - param_3;
 }
 return (int)cVar2;
}

/* @@ 0xFFF257F9 sub_FFF257F9 | 139B | ghidra | callers(1): sub_FFF258BD */
void sub_FFF257F9(void)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 byte bVar6;
 char cVar7;
 char cVar8;
 uVar1 = (uint)DAT_00003467;
 if (((DAT_0000d5f1 & 0x80) != 0) ||
  (cVar7 = DAT_0000346c, cVar8 = DAT_0000346d,
  (bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) {
  cVar7 = '\0';
  cVar8 = '\0';
 }
 iVar2 = sub_FFF257C0();
 bVar6 = 6;
 if (iVar2 != 0) {
  bVar6 = 4;
 }
 iVar3 = sub_FFF257D5(cVar7 + DAT_00003468,uVar1,bVar6);
 iVar4 = sub_FFF257D5(cVar8 + DAT_00003468,uVar1,bVar6);
 iVar5 = iVar4;
 if (iVar3 < iVar4) {
  iVar5 = iVar3;
  iVar3 = iVar4;
 }
 DAT_0000b241._1_1_ = ((char)iVar3 - bVar6) + '\x01';
 DAT_0000b243._0_1_ = bVar6 + (char)iVar5 + -1;
 if (iVar2 != 0) {
  DAT_0000b241._0_1_ = DAT_0000b241._0_1_ | 2;
 }
 else {
  DAT_0000b241._0_1_ = DAT_0000b241._0_1_ & 0xfd;
 }
 return;
}

/* @@ 0xFFF25884 sub_FFF25884 | 57B | ghidra | callers(1): sub_FFF258BD */
void sub_FFF25884(void)
{
 if ((DAT_0000d5f2 & 0xf) == 9) {
  DAT_0000b243._0_1_ = '\n';
 }
 else {
  DAT_0000b243._0_1_ = (&LAB_fff9b6cf)[DAT_0000d5f2 >> 4];
 }
 DAT_0000b241._0_1_ = DAT_0000b241._0_1_ & 0xfd;
 DAT_0000b241._1_1_ = -DAT_0000b243._0_1_;
 return;
}

/* @@ 0xFFF258BD sub_FFF258BD | 70B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF258BD(void)
{
 DAT_0000b241._0_1_ = DAT_0000b241._0_1_ | 8;
 if (DAT_00003462 == '\0') {
  sub_FFF25884();
 }
 else {
  sub_FFF257F9();
 }
 if ((((DAT_0000d5f1 & 0x80) == 0) && (DAT_00003462 != '\0')) &&
  ((DAT_0000346c != '\0' || (DAT_0000346d != '\0')))) {
  DAT_0000b241._0_1_ = DAT_0000b241._0_1_ | 4;
 }
 return;
}

/* @@ 0xFFF25903 sub_FFF25903 | 103B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25903(char param_1,char param_2)
{
 char cVar1;
 byte bVar2;
 if (param_2 == '\0') {
  if (param_1 == '\0') {
   cVar1 = sub_FFF1D6DD();
   bVar2 = 0;
   if (cVar1 == '\x01') {
    bVar2 = (&LAB_fff9b6d2)[DAT_0000c0d5];
   }
   else if ((DAT_0000c0d0 & 0x80) != 0) {
    bVar2 = 1;
   }
   DAT_0000b219 = DAT_0000b219 & 0xe7 | (bVar2 & 3) << 3;
  }
  else if ((DAT_0000c0d0 & 0x80) != 0) {
   DAT_0000b21a = DAT_0000b21a | 0x40;
   return;
  }
 }
 return;
}

/* @@ 0xFFF2596A sub_FFF2596A | 44B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF2596A(void)
{
 char cVar1;
 cVar1 = sub_FFF0E487(DAT_0000d5eb & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 if (cVar1 == '\0') {
  if ((DAT_0000c0d0 & 0x40) == 0) {
   DAT_0000b221 = DAT_0000b221 & 0x7f;
  }
  else {
   DAT_0000b221 = DAT_0000b221 | 0x80;
  }
 }
 return;
}

/* @@ 0xFFF25996 sub_FFF25996 | 38B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25996(void)
{
 bool bVar1;
 char cVar2;
 cVar2 = sub_FFF05B29();
 bVar1 = false;
 if ((cVar2 != '\0') && ((DAT_0000a81b & 0x80) != 0)) {
  bVar1 = true;
 }
 if (bVar1) {
  DAT_0000b219 = DAT_0000b219 | 0x80;
 }
 else {
  DAT_0000b219 = DAT_0000b219 & 0x7f;
 }
 return;
}

/* @@ 0xFFF259BC sub_FFF259BC | 46B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF259BC(void)
{
 int iVar1;
 iVar1 = sub_FFF425CF();
 if (iVar1 == 0) {
  if ((DAT_0000da94 & 0x80) == 0) {
   DAT_0000b217 = DAT_0000b217 & 0x7f;
  }
  else {
   DAT_0000b217 = DAT_0000b217 | 0x80;
  }
 }
 return;
}

/* @@ 0xFFF259EA sub_FFF259EA | 39B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF259EA(void)
{
 DAT_0000b217 = DAT_0000b217 & 0xf9 | (DAT_00011a23 >> 6) << 1;
 return;
}

/* @@ 0xFFF25A11 sub_FFF25A11 | 62B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25A11(char param_1)
{
 bool bVar1;
 bVar1 = false;
 if (((DAT_0000c33c != '\0') && ((DAT_0000d5f2 & 0xf) == 8)) && ((DAT_0000d5f9 & 0xf) == 8)) {
  bVar1 = true;
 }
 if (param_1 == '\0') {
  if (bVar1) {
   DAT_0000b246 = DAT_0000b246 | 0x20;
  }
  else {
   DAT_0000b246 = DAT_0000b246 & 0xdf;
  }
  return;
 }
 if (bVar1) {
  DAT_0000b219 = DAT_0000b219 | 2;
 }
 else {
  DAT_0000b219 = DAT_0000b219 & 0xfd;
 }
 return;
}

/* @@ 0xFFF25A4F sub_FFF25A4F | 89B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25A4F(char param_1)
{
 byte bVar1;
 uint uVar2;
 bVar1 = sub_FFF68587();
 uVar2 = (uint)bVar1;
 if (2 < uVar2) {
  uVar2 = 0;
 }
 if (param_1 == '\0') {
  DAT_0000b246 = DAT_0000b246 & 0x3f | (&DAT_fff9b6d5)[uVar2] << 6;
  return;
 }
 DAT_0000b219 = DAT_0000b219 & 0xf3 | ((&DAT_fff9b6d8)[uVar2] & 3) << 2;
 return;
}

/* @@ 0xFFF25AA8 sub_FFF25AA8 | 166B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25AA8(char param_1,char param_2)
{
 byte bVar1;
 uint uVar2;
 bool bVar5;
 uint uVar3;
 int iVar4;
 int iVar6;
 uVar2 = sub_FFF3F6B0();
 iVar6 = 1;
 if (param_2 == '\0') {
  if ((DAT_0000d5aa & 0x20) != 0) {
   iVar6 = 0;
   if ((DAT_0000aef9 & 0x80) != 0) {
    iVar6 = 4;
   }
   goto LAB_fff25b1c;
  }
  if (((DAT_0000da85 & 0x10) != 0) && ((DAT_0000d5aa & 0x80) != 0)) {
   iVar6 = 3;
   goto LAB_fff25b1c;
  }
  if ((((DAT_0000c2b8 == 0) || (bVar5 = sub_FFF3F694(), bVar5)) ||
    (uVar3 = sub_FFF0E548(uVar2,1 < DAT_0000c2b8), (uVar3 & 0x80) == 0)) ||
   (iVar4 = sub_FFF0E5BE(uVar2), iVar4 == 0)) goto LAB_fff25b1c;
 }
 iVar6 = 2;
LAB_fff25b1c:
 if (param_1 == '\0') {
  bVar1 = (&DAT_fff9b6db)[iVar6];
 }
 else {
  bVar1 = (&DAT_fff9b6e0)[iVar6];
 }
 DAT_0000b217 = DAT_0000b217 & 0x8f | (bVar1 & 7) << 4;
 return;
}

/* @@ 0xFFF25B4E sub_FFF25B4E | 85B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25B4E(char param_1)
{
 byte bVar1;
 bVar1 = sub_FFF36708(DAT_0000d5e9);
 if (param_1 == '\0') {
  DAT_0000b219 = DAT_0000b219 & 0xf8 | (&LAB_fff9b6e5)[bVar1] & 7;
  return;
 }
 DAT_0000b21a = DAT_0000b21a & 199 | ((&LAB_fff9b6e5)[bVar1] & 7) << 3;
 return;
}

/* @@ 0xFFF25BA3 sub_FFF25BA3 | 80B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25BA3(void)
{
 byte bVar1;
 uint uVar2;
 uVar2 = 0;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 if ((&DAT_0000c17e)[(uint)bVar1 * 3 + (uint)DAT_0000d5ff] != '\0') {
  uVar2 = DAT_0000d5ff + 1;
 }
 DAT_0000b21a = DAT_0000b21a & 0x1f | (&DAT_fff9b6ed)[uVar2 & 0xff] << 5;
 return;
}

/* @@ 0xFFF25BF3 sub_FFF25BF3 | 36B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25BF3(void)
{
 byte bVar1;
 bVar1 = sub_FFF21456();
 DAT_0000b221 = DAT_0000b221 & 0xe7 | ((&DAT_fff9b6f1)[bVar1] & 3) << 3;
 return;
}

/* @@ 0xFFF25C17 sub_FFF25C17 | 245B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25C17(char param_1)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 int iVar4;
 bool bVar5;
 char cVar6;
 byte bVar7;
 bVar1 = false;
 iVar4 = sub_FFF1F33F();
 bVar2 = false;
 bVar3 = false;
 if ((iVar4 != 0) && (bVar5 = sub_FFF1F38B(), bVar5)) {
  bVar1 = true;
 }
 if ((DAT_0000e9e2 & 0x20) == 0) {
  if ((DAT_0000e9e2 & 0x10) == 0) {
   cVar6 = sub_FFF4DE1B();
   if ((cVar6 != '\0') && (bVar7 = sub_FFF4DCA1(), bVar7 == 8)) goto LAB_fff25c66;
   cVar6 = sub_FFF4DE11();
   if ((cVar6 == '\0') || (bVar7 = sub_FFF4DCA1(), bVar7 != 8)) goto LAB_fff25c7a;
  }
  else if ((DAT_0000aef9 & 0x80) == 0) goto LAB_fff25c7a;
  bVar2 = true;
 }
 else {
  if ((DAT_0000aef9 & 0x80) == 0) goto LAB_fff25c7a;
LAB_fff25c66:
  bVar3 = true;
 }
LAB_fff25c7a:
 if (param_1 != '\0') {
  if (bVar2) {
   DAT_0000b219 = DAT_0000b219 & 0x3f | 0x40;
  }
  else {
   if (!bVar3) {
    DAT_0000b219 = DAT_0000b219 & 0x3f;
    return;
   }
   DAT_0000b219 = DAT_0000b219 & 0x3f | 0x80;
  }
  return;
 }
 if (bVar1) {
  DAT_0000b21a = DAT_0000b21a & 0xf9 | 2;
  return;
 }
 if (bVar2) {
  DAT_0000b21a = DAT_0000b21a & 0xf9 | 4;
  return;
 }
 if (bVar3) {
  DAT_0000b21a = DAT_0000b21a | 6;
 }
 else {
  DAT_0000b21a = DAT_0000b21a & 0xf9;
 }
 return;
}

/* @@ 0xFFF25D0C sub_FFF25D0C | 35B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25D0C(char param_1)
{
 byte bVar1;
 bVar1 = sub_FFF1ED5E();
 if (param_1 == '\0') {
  if ((bVar1 & 1) == 0) {
   DAT_0000b221 = DAT_0000b221 & 0xdf;
  }
  else {
   DAT_0000b221 = DAT_0000b221 | 0x20;
  }
  return;
 }
 if ((bVar1 & 1) == 0) {
  DAT_0000b21a = DAT_0000b21a & 0xfb;
 }
 else {
  DAT_0000b21a = DAT_0000b21a | 4;
 }
 return;
}

/* @@ 0xFFF25D2F sub_FFF25D2F | 61B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25D2F(void)
{
 char cVar1;
 cVar1 = sub_FFF0E479(DAT_0000d5eb & 0xf);
 if ((DAT_0000bf33 == '\0') &&
  ((((cVar1 == '\0' || (cVar1 == '\x01')) || (cVar1 == '\x02')) || (cVar1 == '\x03')))) {
  if ((DAT_0000c0cf & 2) == 0) {
   DAT_0000b221 = DAT_0000b221 & 0xbf;
  }
  else {
   DAT_0000b221 = DAT_0000b221 | 0x40;
  }
 }
 return;
}

/* @@ 0xFFF25D6C sub_FFF25D6C | 66B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25D6C(char param_1)
{
 byte bVar2;
 int iVar1;
 bool bVar3;
 bVar2 = sub_FFF36DC8();
 bVar3 = false;
 if (bVar2 != 0) {
  iVar1 = sub_FFF36E17();
  bVar3 = true;
  if (iVar1 != 0) {
   bVar3 = (DAT_0000aef9 & 0x80) != 0;
  }
 }
 if (param_1 == '\0') {
  if (bVar3) {
   DAT_0000b21a = DAT_0000b21a | 8;
  }
  else {
   DAT_0000b21a = DAT_0000b21a & 0xf7;
  }
  return;
 }
 if (bVar3) {
  DAT_0000b21a = DAT_0000b21a | 2;
 }
 else {
  DAT_0000b21a = DAT_0000b21a & 0xfd;
 }
 return;
}

/* @@ 0xFFF25DAE sub_FFF25DAE | 56B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25DAE(void)
{
 bool bVar1;
 bVar1 = false;
 if ((DAT_0000af04 != '\0') || ((DAT_0000af03 != '\0' && ((DAT_0000aef9 & 0x80) != 0)))) {
  bVar1 = true;
 }
 if (bVar1) {
  DAT_0000b217 = DAT_0000b217 | 8;
 }
 else {
  DAT_0000b217 = DAT_0000b217 & 0xf7;
 }
 return;
}

/* @@ 0xFFF25DE6 sub_FFF25DE6 | 35B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25DE6(char param_1)
{
 if (param_1 == '\0') {
  if ((DAT_0000bf36 & 1) == 0) {
   DAT_0000b21a = DAT_0000b21a & 0xef;
  }
  else {
   DAT_0000b21a = DAT_0000b21a | 0x10;
  }
  return;
 }
 if ((DAT_0000bf36 & 1) == 0) {
  DAT_0000b21a = DAT_0000b21a & 0xfe;
 }
 else {
  DAT_0000b21a = DAT_0000b21a | 1;
 }
 return;
}

/* @@ 0xFFF25E09 sub_FFF25E09 | 115B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25E09(void)
{
 byte *pbVar1;
 undefined **ppuVar2;
 int iVar3;
 uint uVar4;
 byte abStack_4 [4];
 pbVar1 = abStack_4;
 if ((DAT_0000d3be & 0x40) != 0) {
  DAT_0000b241._0_1_ = DAT_0000b241._0_1_ | 1;
  return;
 }
 ppuVar2 = &PTR_DAT_fff9e9c0;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar1 = *(undefined1 *)ppuVar2;
  pbVar1 = pbVar1 + 1;
  ppuVar2 = (undefined **)((int)ppuVar2 + 1);
 }
 uVar4 = (DAT_0000d3c4 & 7) >> 1;
 if ((uVar4 != 0) &&
  (((((DAT_0000d5a8 & 0x80) == 0 && ((DAT_0000d5a8 & 0x40) == 0)) || (DAT_0000d5af == '\0')) ||
   ((DAT_0000aef9 & 0x80) != 0)))) {
  DAT_0000b22b = DAT_0000b22b & 0xe7 | (abStack_4[uVar4] & 3) << 3;
 }
 return;
}

/* @@ 0xFFF25E7C sub_FFF25E7C | 149B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25E7C(char param_1)
{
 char cVar1;
 int iVar2;
 iVar2 = (uint)DAT_0000d5ad * 0x24;
 if (param_1 != '\0') {
  DAT_0000b219 = DAT_0000b219 & 0xcf |
         ((&DAT_fff9b6fb)[((byte)(&DAT_0000d3c4)[iVar2] & 0x1f) >> 3] & 3) << 4;
  return;
 }
 cVar1 = sub_FFF0E479((byte)(&DAT_0000d3c3)[iVar2] & 0xf);
 if (cVar1 == '\x04') {
  cVar1 = *(char *)((int)&PTR_DAT_fff9b6f4 + (((byte)(&DAT_0000d3c4)[iVar2] & 0x7f) >> 5));
 }
 else if (cVar1 == '\x05') {
  cVar1 = (&DAT_fff9b6f8)[((byte)(&DAT_0000d3c4)[iVar2] & 0x1f) >> 3];
 }
 else {
  cVar1 = '\0';
 }
 DAT_0000b22a = DAT_0000b22a & 0x1f | cVar1 << 5;
 return;
}

/* @@ 0xFFF25F11 sub_FFF25F11 | 119B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25F11(char param_1)
{
 if (param_1 == '\0') {
  DAT_0000b221 = DAT_0000b221 & 0xf8 | (&DAT_fff9b6fe)[DAT_0000c2b0] & 7;
  DAT_0000b224 = DAT_0000b17d;
  DAT_0000b222 = DAT_0000b17e;
  DAT_0000b223 = DAT_0000b17f;
  return;
 }
 DAT_0000b21b = DAT_0000b21b & 0x1f | (&DAT_fff9b6fe)[DAT_0000c2b0] << 5;
 DAT_0000b21e = DAT_0000b17d;
 DAT_0000b21c = DAT_0000b17e;
 DAT_0000b21d = DAT_0000b17f;
 return;
}

/* @@ 0xFFF25F88 sub_FFF25F88 | 111B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF25F88(char param_1)
{
 int iVar1;
 char cVar2;
 cVar2 = '\0';
 if (((DAT_0000c0cf & 0x10) == 0) && ((DAT_0000c0cf & 8) == 0)) {
  if (((DAT_0000d3be & 0x80) == 0) &&
   (((DAT_0000c0cf & 0x20) != 0 &&
    (iVar1 = sub_FFF0F91E((int)(&DAT_0000d3bf + (uint)DAT_0000d5ad * 9)), iVar1 != 0)))) {
   cVar2 = '\x02';
  }
 }
 else {
  cVar2 = '\x01';
 }
 if (param_1 == '\0') {
  DAT_0000b219 = DAT_0000b219 & 0x9f | cVar2 << 5;
  return;
 }
 if (cVar2 == '\x01') {
  DAT_0000b21a = DAT_0000b21a | 0x80;
 }
 else {
  DAT_0000b21a = DAT_0000b21a & 0x7f;
 }
 return;
}

/* @@ 0xFFF260C0 sub_FFF260C0 | 19B | ghidra | callers(1): sub_FFF4877B */
void sub_FFF260C0(void)
{
 DAT_0000af01 = 0;
 DAT_0000da42 = 0xaf;
 return;
}

/* @@ 0xFFF260D3 sub_FFF260D3 | 125B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF260D3(void)
{
 bool bVar1;
 char cVar2;
 char cVar3;
 cVar3 = '\0';
 bVar1 = false;
 if (((DAT_0000c34c != '\0') && (DAT_0000dd29 == '\x01')) &&
  (cVar3 = '\x03', DAT_0000dd28 != '\x01')) {
  cVar3 = DAT_0000af01;
 }
 if (DAT_0000d189 != '\0') {
  cVar2 = sub_FFF54D60();
  bVar1 = true;
  if ((cVar2 != '\0') && ((DAT_0000aef9 & 0x80) == 0)) {
   bVar1 = false;
  }
 }
 if (bVar1) {
  DAT_0000b218 = DAT_0000b218 & 0x3f | cVar3 << 6 | 0x20;
 }
 else {
  DAT_0000b218 = DAT_0000b218 & 0x1f | cVar3 << 6;
 }
 return;
}

/* @@ 0xFFF26150 sub_FFF26150 | 28B | ghidra | callers(5): sub_FFF11420, sub_FFF261D8, sub_FFF316AD, sub_FFF33A74, sub_FFF55B61 */
bool sub_FFF26150(int param_1,uint param_2)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF2BE21();
 uVar1 = sub_FFF1B387(param_1,param_2 & 0xff,cVar2);
 return uVar1 == 0;
}

/* @@ 0xFFF2616C sub_FFF2616C | 42B | ghidra | callers(3): sub_FFF24B9F, sub_FFF261D8, sub_FFF2652E */
undefined4 sub_FFF2616C(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_0000c0d0 & 2) != 0) && (cVar1 = sub_FFF1D6DD(), cVar1 == '\x05')) && (9 < DAT_0000da74)
  ) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF26196 sub_FFF26196 | 56B | ghidra | callers(2): sub_FFF261D8, sub_FFF2652E | strings: V Err  */
void sub_FFF26196(char *param_1)
{
 ushort uVar2;
 char *pcVar1;
 char *pcVar3;
 int iVar4;
 byte abStack_10 [4];
 char acStack_c [3];
 char acStack_9 [5];
 uVar2 = sub_FFF4552D();
 sub_FFF1AA0A((int)abStack_10,(uint)uVar2,3);
 sub_FFF1ACD2(acStack_c,abStack_10,3);
 pcVar3 = "V Err ";
 pcVar1 = param_1;
 for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar1 = param_1 + 6;
 pcVar3 = acStack_9;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 return;
}

/* @@ 0xFFF261CE sub_FFF261CE | 10B | ghidra | callers(2): sub_FFF107BA, sub_FFF4CB7D */
void sub_FFF261CE(void)
{
 DAT_0000da74 = 0;
 return;
}

/* @@ 0xFFF261D8 sub_FFF261D8 | 709B | ghidra | callers(1): sub_FFF2652E | strings: GROUP    */
void sub_FFF261D8(void)
{
 int iVar1;
 undefined2 *puVar2;
 bool bVar7;
 char cVar8;
 ushort uVar5;
 ushort uVar6;
 uint uVar3;
 byte bVar9;
 char *pcVar4;
 char *pcVar10;
 undefined1 uVar11;
 uint uVar12;
 undefined4 uVar13;
 iVar1 = sub_FFF4D6DB();
 if ((iVar1 == 3) && ((DAT_0000aef9 & 0x80) != 0)) {
  iVar1 = 4;
 }
 DAT_0000b227 = (undefined1)iVar1;
 sub_FFF4D765(&DAT_0000b229,0x10);
 sub_FFF4D72C((undefined1 *)&DAT_0000b239,8);
 DAT_0000b228 = sub_FFF26150(0xb229,0x10);
 iVar1 = sub_FFF2616C();
 uVar11 = 0;
 uVar13 = 0xfff26237;
 sub_FFF4D7FE((undefined1 *)((int)&DAT_0000b251 + 2),8);
 sub_FFF2509E(&DAT_0000b25b,DAT_0000084c,'\0','\x01',CONCAT13(1,(int3)uVar13));
 sub_FFF28053(&DAT_0000b25b,'\n','.','\t');
 sub_FFF28053(&DAT_0000b25b,'\n',' ','\x04');
 puVar2 = &DAT_0000b243;
 if (iVar1 == 1) {
  for (iVar1 = 0x10; iVar1 != 0; iVar1 = iVar1 + -1) {
   *(undefined1 *)puVar2 = 0x20;
   puVar2 = (undefined2 *)((int)puVar2 + 1);
  }
  sub_FFF26196((char *)&DAT_0000b243);
 }
 else {
  sub_FFF4D804((undefined1 *)&DAT_0000b243,0x10);
  bVar7 = sub_FFF26150(0xb243,0x10);
  if (bVar7) {
   bVar7 = sub_FFF26150(0xb253,8);
   uVar11 = 1;
   if (bVar7) {
    uVar11 = 2;
   }
  }
 }
 DAT_0000b241._1_1_ = uVar11;
 bVar7 = sub_FFF58C82((uint)DAT_0000d061);
 if (!bVar7) {
  DAT_0000b265 = 1;
 }
 cVar8 = sub_FFF4CB27();
 if (cVar8 == '\x01') {
  DAT_0000b226 = DAT_0000b226 & 0x7f;
  uVar5 = sub_FFF4D7BF();
  uVar6 = sub_FFF4D7DF();
  cVar8 = sub_FFF4D7AF();
 }
 else {
  DAT_0000b226 = DAT_0000b226 | 0x80;
  uVar5 = sub_FFF4D822();
  uVar6 = sub_FFF4D826();
  cVar8 = sub_FFF4D812();
 }
 uVar12 = (uint)uVar6;
 if ((DAT_0000d5a8 & 0x40) != 0) {
  DAT_0000b226 = DAT_0000b226 & 0x9f | 0x20;
 }
 if ((DAT_0000c101 & 0x80) == 0) {
  uVar3 = sub_FFF4D68D();
  DAT_0000b226 = DAT_0000b226 & 0x9f | (byte)((uVar3 & 3) << 5);
 }
 else if ((DAT_0000aef9 & 0x80) == 0) {
  DAT_0000b25e = 10;
  DAT_0000b226 = DAT_0000b226 & 0x9f;
  DAT_0000b262 = 10;
 }
 else {
  DAT_0000b226 = DAT_0000b226 & 0x9f | 0x20;
 }
 DAT_0000b241._0_1_ = 1;
 bVar9 = sub_FFF4D69D();
 if (bVar9 == 1) {
  uVar3 = (uint)(ushort)(uVar5 + 1);
  DAT_0000b266 = (char)((uVar3 % 1000) / 100) + '0';
  DAT_0000b267 = (char)((uVar3 % 100) / 10) + '0';
  DAT_0000b268 = (char)(uVar5 + 1) + (char)(uVar3 / 10) * -10 + '0';
  if ((DAT_0000b266 == '0') && (DAT_0000b266 = ' ', DAT_0000b267 == '0')) {
   DAT_0000b267 = ' ';
  }
  sub_FFF28053(&DAT_0000b266,'\x03','0','\x0f');
  DAT_0000b269 = (char)((uVar12 % 1000) / 100) + '0';
  pcVar4 = &DAT_0000b269;
  DAT_0000b26a = (char)((uVar12 % 100) / 10) + '0';
  cVar8 = (char)uVar6 + (char)(uVar12 / 10) * -10 + '0';
  DAT_0000b26b = cVar8;
  if ((DAT_0000b269 == '0') &&
   (DAT_0000b26b = ' ', bVar7 = DAT_0000b26a == '0', DAT_0000b269 = DAT_0000b26a,
   DAT_0000b26a = cVar8, bVar7)) {
   DAT_0000b26a = ' ';
   DAT_0000b269 = cVar8;
  }
  cVar8 = '\x03';
 }
 else {
  if (bVar9 != 2) goto LAB_fff2648a;
  pcVar4 = &DAT_0000b266;
  pcVar10 = "GROUP   ";
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar4 = *pcVar10;
   pcVar4 = pcVar4 + 1;
   pcVar10 = pcVar10 + 1;
  }
  pcVar4 = &DAT_0000b266;
  DAT_0000b26c = (char)(((uint)(byte)(cVar8 + 1U) % 100) / 10) + '0';
  DAT_0000b26b = '\x17';
  DAT_0000b26d = (byte)(cVar8 + 1U) % 10 + 0x30;
  cVar8 = '\b';
 }
 sub_FFF28053(pcVar4,cVar8,'0','\x0f');
LAB_fff2648a:
 DAT_0000b226 = DAT_0000b226 & 0xe7 | (bVar9 & 3) << 3;
 return;
}

/* @@ 0xFFF2649D sub_FFF2649D | 115B | ghidra | callers(3): sub_FFF26510, sub_FFF3006C, sub_FFF30325 */
void sub_FFF2649D(undefined1 *param_1,char param_2)
{
 char cVar2;
 undefined1 uVar3;
 undefined1 *puVar1;
 int iVar4;
 undefined4 uVar5;
 byte local_10 [4];
 byte abStack_c [4];
 cVar2 = sub_FFF3942F();
 if (cVar2 != '\0') {
  uVar5 = 0xfff264b5;
  sub_FFF395DA(local_10);
  if (param_2 != '\0') {
   local_10[2] = 0;
   local_10[0] = 2;
   local_10[1] = 1;
   uVar5 = CONCAT22(DAT_0000c338 * -5,(short)uVar5);
   sub_FFF5CBFC(local_10,abStack_c,local_10,abStack_c,uVar5);
  }
  sub_FFF25044(abStack_c,param_1,1,'\x02',CONCAT22(0x200,CONCAT11(6,(char)uVar5)));
  uVar3 = sub_FFF396A3();
  param_1[4] = uVar3;
  return;
 }
 puVar1 = param_1;
 for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 param_1[4] = 0;
 return;
}

/* @@ 0xFFF26510 sub_FFF26510 | 30B | ghidra | callers(1): sub_FFF2652E */
void sub_FFF26510(char param_1)
{
 undefined1 *puVar1;
 if (param_1 == '\0') {
  puVar1 = &DAT_0000b225;
 }
 else {
  puVar1 = &DAT_0000b221;
 }
 sub_FFF2649D(puVar1,DAT_0000c33a);
 return;
}

/* @@ 0xFFF2652E sub_FFF2652E | 584B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF2652E(char param_1,char param_2)
{
 bool bVar1;
 char cVar5;
 char cVar6;
 int iVar2;
 byte bVar7;
 uint uVar3;
 undefined1 *puVar4;
 undefined1 *puVar8;
 bool bVar9;
 bool bVar10;
 if (param_1 == '\0') {
  DAT_0000b1fa = 1;
  bVar10 = false;
  iVar2 = sub_FFF2616C();
  bVar1 = false;
  if ((((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) || (iVar2 != 0)) {
   if (iVar2 == 1) {
    puVar4 = &DAT_0000b231;
    bVar10 = false;
    bVar1 = true;
    for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar4 = 0x20;
     puVar4 = puVar4 + 1;
    }
    sub_FFF26196(&DAT_0000b231);
   }
  }
  else if ((DAT_0000c410 == '\x01') || (DAT_0000c410 == '\x02')) {
   bVar7 = sub_FFF2B194();
   sub_FFF2B0F0(bVar7);
   cVar5 = sub_FFF2BE21();
   uVar3 = sub_FFF1B387(0xd596,0x10,cVar5);
   if (0 < (int)uVar3) {
    bVar10 = DAT_0000c410 != '\x01';
    puVar4 = &DAT_0000b231;
    puVar8 = &DAT_0000d596;
    bVar1 = true;
    for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar4 = *puVar8;
     puVar4 = puVar4 + 1;
     puVar8 = puVar8 + 1;
    }
   }
  }
  if (bVar10) {
   DAT_0000b1f9 = DAT_0000b1f9 | 0x20;
  }
  else {
   DAT_0000b1f9 = DAT_0000b1f9 & 0xdf;
  }
  if (bVar1) {
   DAT_0000b22a = DAT_0000b22a | 1;
  }
  else {
   DAT_0000b22a = DAT_0000b22a & 0xfe;
  }
  sub_FFF25296(param_2);
  if (param_2 == '\0') {
   sub_FFF253A1();
   sub_FFF253DE();
   sub_FFF25585();
  }
  if ((DAT_0000d3be & 0x80) == 0) {
   sub_FFF258BD();
   sub_FFF25BA3();
   sub_FFF25BF3();
   sub_FFF25D2F();
   sub_FFF2596A();
   sub_FFF25996();
   sub_FFF25E09();
  }
  sub_FFF2501F(0,&DAT_0000b257);
 }
 else {
  DAT_0000b1fa = 2;
  if ((DAT_0000c411 & 1) == 0) {
   DAT_0000b1f9 = DAT_0000b1f9 & 0xdf;
  }
  else {
   DAT_0000b1f9 = DAT_0000b1f9 | 0x20;
  }
  sub_FFF261D8();
  sub_FFF2501F(0,(undefined1 *)((int)&DAT_0000b21f + 1));
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF255AC(param_1);
  sub_FFF256AA(param_1);
  sub_FFF25A11(param_1);
  sub_FFF25AA8(param_1,param_2);
  sub_FFF259BC();
  sub_FFF25B4E(param_1);
  sub_FFF25E7C(param_1);
  sub_FFF25C17(param_1);
  sub_FFF25D0C(param_1);
  sub_FFF25D6C(param_1);
  sub_FFF25903(param_1,param_2);
  sub_FFF25DAE();
 }
 sub_FFF25DE6(param_1);
 sub_FFF25F11(param_1);
 sub_FFF25F88(param_1);
 sub_FFF260D3();
 sub_FFF26510(param_1);
 sub_FFF259EA();
 sub_FFF25A4F(param_1);
 bVar1 = false;
 bVar7 = 0;
 bVar10 = false;
 if (((((DAT_0000a85e & 0x80) != 0) &&
   ((bVar9 = (DAT_0000a85e & 0x40) == 0, !bVar9 || ((DAT_0000a85e & 0x20) != 0)))) &&
   (DAT_0000c311 != '\0')) &&
  ((bVar1 = true, bVar7 = DAT_0000a85b, bVar9 && ((DAT_0000a85e & 0x20) != 0)))) {
  bVar10 = true;
 }
 cVar5 = sub_FFF68850();
 if ((cVar5 == '\0') ||
  ((((DAT_0000c310 == '\0' && (DAT_0000c2d8 != '\x16')) && (DAT_0000c2d9 != '\x16')) ||
   ((bVar1 && (cVar6 = sub_FFF0E479(DAT_0000d5eb & 0xf), cVar6 == '\x01')))))) {
  if (!bVar10) goto LAB_fff26090;
 }
 else {
  bVar1 = false;
  bVar7 = DAT_00011c46 + 1;
  if (cVar5 != '\x02') goto LAB_fff26090;
 }
 if ((DAT_0000aef9 & 0x80) == 0) {
  bVar7 = 0;
 }
LAB_fff26090:
 if (param_1 == '\0') {
  if ((bVar7 != 0) && (!bVar1)) {
   bVar7 = bVar7 + 4;
  }
 }
 else if (bVar1) {
  return;
 }
 DAT_0000b218 = DAT_0000b218 & 0xe0 | bVar7 & 0x1f;
 return;
}

/* @@ 0xFFF266AD sub_FFF266AD | 208B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF266AD(void)
{
 uint uVar1;
 char cVar3;
 char *pcVar2;
 int iVar4;
 int iVar5;
 byte *pbVar6;
 char *pcVar7;
 int iVar8;
 int iVar9;
 cVar3 = sub_FFF1D739();
 pbVar6 = &DAT_fff9b8c4 + cVar3 * 5;
 iVar8 = 0;
 iVar9 = 5;
 do {
  iVar5 = iVar8 * 5;
  pcVar7 = &DAT_0000b26e + iVar5;
  pcVar2 = pcVar7;
  for (iVar4 = 5; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  uVar1 = (uint)*pbVar6;
  if (uVar1 != 0) {
   if (uVar1 == 0x2d) {
    if ((DAT_00003462 == '\x01') &&
     (((DAT_0000d5a9 & 0x40) == 0 || ((DAT_0000a81b & 0x80) == 0)))) {
     pcVar7[0] = 'B';
     pcVar7[1] = 'W';
    }
   }
   else if (uVar1 == 0x2e) {
    cVar3 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
    cVar3 = sub_FFF1A920(DAT_0000d5e9,(int)cVar3,(uint)(DAT_0000d5f2 >> 4));
    if (cVar3 == '\0') {
     builtin_strncpy(&DAT_0000b26e + iVar5,"SHAR",4);
     *(undefined1 *)(iVar5 + 0xb272) = 0x50;
    }
    else if (cVar3 == '\x01') {
     builtin_strncpy(&DAT_0000b26e + iVar5,"SOFT",4);
    }
   }
   else {
    pcVar2 = &DAT_fff9b702 + uVar1 * 5;
    iVar4 = 5;
    do {
     if (*pcVar2 == '\0') break;
     *pcVar7 = *pcVar2;
     pcVar2 = pcVar2 + 1;
     iVar4 = iVar4 + -1;
     pcVar7 = pcVar7 + 1;
    } while (iVar4 != 0);
   }
  }
  pbVar6 = pbVar6 + 1;
  iVar8 = iVar8 + 1;
  iVar9 = iVar9 + -1;
  if (iVar9 == 0) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF2677D sub_FFF2677D | 148B | ghidra | callers(2): sub_FFF27959, sub_FFF27A65 */
void sub_FFF2677D(uint param_1,undefined1 *param_2,char param_3)
{
 undefined1 uVar1;
 undefined2 uVar2;
 undefined1 uStack_c;
 undefined1 auStack_b [3];
 if (param_3 == '\0') goto LAB_fff267a5;
 if (param_1 == 0) {
LAB_fff2679f:
  uVar1 = 0x20;
 }
 else if ((int)param_1 < 0) {
  uVar1 = 0x2d;
  param_1 = -param_1;
 }
 else {
  uVar1 = 0x2b;
  if (param_3 != '\x02') goto LAB_fff2679f;
 }
 *param_2 = uVar1;
 param_2 = param_2 + 1;
LAB_fff267a5:
 if ((int)param_1 < 1000) {
  uVar2 = 0x67b3;
  sub_FFF1A9E2(&uStack_c,param_1 & 0xffff);
  sub_FFF2507E(&uStack_c,param_2,0,'\x03',CONCAT22(0x106,uVar2));
  uVar1 = 0x20;
 }
 else {
  uVar2 = 0x67da;
  sub_FFF1A9E2(&uStack_c,param_1 / 100 & 0xffff);
  if ((int)param_1 < 10000) {
   sub_FFF25044(auStack_b,param_2,1,'\x01',CONCAT22(0x101,CONCAT11(6,(char)uVar2)));
  }
  else {
   sub_FFF2507E(&uStack_c,param_2,1,'\x03',CONCAT22(0x106,uVar2));
  }
  uVar1 = 0x6b;
 }
 param_2[3] = uVar1;
 return;
}

/* @@ 0xFFF26811 sub_FFF26811 | 311B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF26811(void)
{
 uint uVar1;
 char cVar2;
 uVar1 = (uint)DAT_0000aefa;
 DAT_0000b564 = (&DAT_fff9b691)[uVar1 * 2];
 if (uVar1 == 1) {
  sub_FFF2685D();
 }
 else if (uVar1 == 2) {
  sub_FFF2688F();
 }
 else if (uVar1 == 3) {
  sub_FFF26866();
 }
 else if (uVar1 == 5) {
  sub_FFF268BA();
 }
 cVar2 = sub_FFF11D35();
 if (cVar2 == '\0') {
  return;
 }
 sub_FFF11E36();
 return;
}

/* @@ 0xFFF2685D sub_FFF2685D | 9B | ghidra | callers(1): sub_FFF26811 */
void sub_FFF2685D(void)
{
 sub_FFF27959(&DAT_0000b565);
 return;
}

/* @@ 0xFFF26866 sub_FFF26866 | 41B | ghidra | callers(1): sub_FFF26811 */
void sub_FFF26866(void)
{
 DAT_0000b565 = (&DAT_fff9b9f0)[*(byte *)((int)&DAT_0000c0d6 + (uint)((DAT_0000c0d0 & 0x40) != 0))]
 ;
 return;
}

/* @@ 0xFFF2688F sub_FFF2688F | 43B | ghidra | callers(1): sub_FFF26811 */
void sub_FFF2688F(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b565;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 iVar2 = sub_FFF10C0D();
 sub_FFF25349(&DAT_0000b565,(short)iVar2,(DAT_0000c0cf & 0x40) != 0,'\x01');
 return;
}

/* @@ 0xFFF268BA sub_FFF268BA | 19B | ghidra | callers(1): sub_FFF26811 */
void sub_FFF268BA(void)
{
 DAT_0000b565 = DAT_0000aefc;
 return;
}

/* @@ 0xFFF268CD sub_FFF268CD | 163B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF268CD(void)
{
 char cVar1;
 cVar1 = sub_FFF10EC0();
 if (cVar1 == '\0') {
  return;
 }
 sub_FFF111EE();
 return;
}

