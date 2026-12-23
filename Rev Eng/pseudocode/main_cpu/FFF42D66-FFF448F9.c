/* @@ 0xFFF42D66 isr_vec_222 | 142B | ghidra | callers(3): ?, sub_FFF0C9C9, sub_FFF0CA0D */
void isr_vec_222(void)
{
 byte bVar1;
 byte bVar2;
 char cVar3;
 bVar1 = DAT_00088254;
 cVar3 = DAT_00088255;
 bVar2 = DAT_00088254;
 if ((bVar2 & 0x38) != 0) {
  bVar2 = DAT_00088254;
  DAT_00088254 = bVar2 & 199;
  do {
   bVar2 = DAT_00088254;
  } while ((bVar2 & 0x38) != 0);
 }
 sub_FFF0BE18(cVar3,(uint)bVar1);
 sub_FFF0D71F(cVar3,(uint)bVar1);
 return;
}

/* @@ 0xFFF42DBA isr_vec_224 | 69B | ghidra | callers(1): ? */
void isr_vec_224(void)
{
 byte bVar1;
 undefined1 uVar2;
 if (DAT_000002a8 != 0) {
  if (*(char *)(DAT_000002a8 + -1 + DAT_000002a4) == -3) {
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0x7f;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 & 0xfe;
   DAT_000002a8 = 0;
   return;
  }
  DAT_00088253 = *(undefined1 *)(DAT_000002a4 + DAT_000002a8);
  DAT_000002a8 = DAT_000002a8 + 1;
  uVar2 = DAT_00088254;
  bVar1 = DAT_000870e0;
  DAT_000870e0 = bVar1 & 0xfe;
 }
 return;
}

/* @@ 0xFFF42DFF isr_vec_225 | 46B | ghidra | callers(1): ? */
void isr_vec_225(void)
{
 byte bVar1;
 bVar1 = DAT_000870e1;
 DAT_000870e1 = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 if ((bVar1 & 0x80) == 0) {
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 | 0x10;
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 | 0x40;
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 & 0xfb;
  bVar1 = DAT_000870df;
  DAT_000870df = bVar1 & 0xfe;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 | 0x80;
  bVar1 = DAT_000870de;
  DAT_000870de = bVar1 & 0xfe;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 | 0x40;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 & 0xfd;
 }
 return;
}

/* @@ 0xFFF42E2D sub_FFF42E2D | 276B | ghidra | callers(2): sub_FFF42F64, sub_FFF42F7B */
void sub_FFF42E2D(char param_1)
{
 byte bVar1;
 bool bVar2;
 bool bVar3;
 bVar2 = DAT_0000dae1 == '\0';
 if (bVar2) {
  DAT_0000dae1 = '\x01';
 }
 bVar3 = param_1 != DAT_0000dae2;
 DAT_0000dae2 = param_1;
 if (param_1 == '\0') {
  if (bVar3 || bVar2) {
   bVar1 = DAT_00088272;
   DAT_00088272 = bVar1 & 0xbf;
   bVar1 = DAT_0008721d;
   DAT_0008721d = bVar1 & 0x7f;
   bVar1 = DAT_0008721d;
   DAT_0008721d = bVar1 & 0xbf;
   bVar1 = DAT_0008c026;
   DAT_0008c026 = bVar1 & 0xfb;
   DAT_0000dae0 = 0;
   DAT_0000d5ab = DAT_0000d5ab | 0x60;
  }
  DAT_0000dae3 = '\0';
 }
 else if (bVar3 || bVar2) {
  bVar1 = DAT_0008c026;
  DAT_0008c026 = bVar1 | 4;
  bVar1 = DAT_00088274;
  if ((bVar1 & 0x38) != 0) {
   bVar1 = DAT_00088274;
   DAT_00088274 = bVar1 & 199;
   do {
    bVar1 = DAT_00088274;
   } while ((bVar1 & 0x38) != 0);
  }
  bVar1 = DAT_000870ef;
  DAT_000870ef = bVar1 & 0xfe;
  bVar1 = DAT_0008721d;
  DAT_0008721d = bVar1 | 0x80;
  bVar1 = DAT_000870ee;
  DAT_000870ee = bVar1 & 0xfe;
  bVar1 = DAT_0008721d;
  DAT_0008721d = bVar1 | 0x40;
  bVar1 = DAT_00088272;
  DAT_00088272 = bVar1 | 0x40;
  DAT_0000dae3 = '\x01';
  DAT_0000da0a._0_1_ = 0;
 }
 if (((DAT_0000dae3 != '\0') && (0x31 < DAT_0000da0a._0_1_)) &&
  (DAT_0000dae3 = DAT_0000dae3 + -1, DAT_0000dae3 == '\0')) {
  DAT_0000d5ab = DAT_0000d5ab | 0x60;
  DAT_0000dae0 = 1;
 }
 return;
}

/* @@ 0xFFF42F41 sub_FFF42F41 | 35B | ghidra | callers(4): sub_FFF05F65, sub_FFF06096, sub_FFF067C5, sub_FFF1B9B1 */
void sub_FFF42F41(void)
{
 DAT_0000dae1 = 0;
 DAT_0000dae2 = 0;
 DAT_0000dae0 = 0;
 DAT_0000dae3 = 0;
 return;
}

/* @@ 0xFFF42F64 sub_FFF42F64 | 14B | ghidra | callers(6): sub_FFF05F65, sub_FFF06096, sub_FFF0661A, sub_FFF067C5, sub_FFF28C7C */
void sub_FFF42F64(void)
{
 byte bVar1;
 bVar1 = DAT_0008c041;
 sub_FFF42E2D((bVar1 & 2) != 0);
 return;
}

/* @@ 0xFFF42F72 sub_FFF42F72 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF42F72(void)
{
 return DAT_0000dae3;
}

/* @@ 0xFFF42F7B sub_FFF42F7B | 5B | ghidra | callers(0):  */
void sub_FFF42F7B(void)
{
 sub_FFF42E2D('\0');
 return;
}

/* @@ 0xFFF42F80 sub_FFF42F80 | 71B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF42F80(void)
{
 byte bVar1;
 DAT_00088190 = 0x29;
 DAT_00088191 = 0;
 DAT_00088192 = 0;
 DAT_00088194 = 0;
 DAT_00088196 = 0;
 DAT_00088198 = 0xbff;
 bVar1 = DAT_00088171;
 DAT_00088171 = bVar1 & 0xfd;
 bVar1 = DAT_00087091;
 DAT_00087091 = bVar1 & 0xfe;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 | 2;
 bVar1 = DAT_0008735a;
 DAT_0008735a = bVar1 & 0xf8 | 1;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 | 2;
 return;
}

/* @@ 0xFFF42FC7 sub_FFF42FC7 | 52B | ghidra | callers(0):  */
void sub_FFF42FC7(void)
{
 DAT_0000dae5 = DAT_0000dae5 & 0x7f;
 DAT_0000d613 = 0;
 DAT_0000dae4 = DAT_0000dae4 & 0xbc;
 sub_FFF5C62F();
 do {
  DAT_0000d5b9 = 0;
  sub_FFF1B612();
  DAT_0000d613 = 1;
 } while( true );
}

/* @@ 0xFFF42FFB sub_FFF42FFB | 34B | ghidra | callers(0):  */
void sub_FFF42FFB(void)
{
 undefined4 uVar1;
 do {
  sub_FFF4311E();
  DAT_0000dae5 = DAT_0000dae5 | 0x80;
  sub_FFF43139();
  sub_FFF545C5();
  sub_FFF4311E();
  DAT_0000dae5 = DAT_0000dae5 & 0x7f;
  uVar1 = sub_FFF43139();
  sub_FFF005DC(uVar1);
 } while( true );
}

/* @@ 0xFFF4301D sub_FFF4301D | 32B | ghidra | callers(0):  */
void sub_FFF4301D(void)
{
 undefined4 uVar1;
 do {
  sub_FFF4311E();
  DAT_0000dae4 = DAT_0000dae4 | 1;
  sub_FFF43139();
  sub_FFF5C7D2();
  sub_FFF4311E();
  DAT_0000dae4 = DAT_0000dae4 & 0xfe;
  uVar1 = sub_FFF43139();
  sub_FFF005DC(uVar1);
 } while( true );
}

/* @@ 0xFFF4303D sub_FFF4303D | 45B | ghidra | callers(0):  */
void sub_FFF4303D(void)
{
 char cVar2;
 undefined4 uVar1;
 do {
  sub_FFF4311E();
  DAT_0000dae4 = DAT_0000dae4 | 2;
  sub_FFF43139();
  while( true ) {
   sub_FFF57D52();
   cVar2 = sub_FFF582A0();
   if (cVar2 != '\0') break;
   sub_FFF430F9();
  }
  sub_FFF4311E();
  DAT_0000dae4 = DAT_0000dae4 & 0xfd;
  uVar1 = sub_FFF43139();
  sub_FFF005DC(uVar1);
 } while( true );
}

/* @@ 0xFFF4306A sub_FFF4306A | 26B | ghidra | callers(0):  */
void sub_FFF4306A(void)
{
 undefined4 uVar1;
 do {
  while( true ) {
   uVar1 = sub_FFF79C3D();
   if (DAT_0000dae8 != '\0') break;
   sub_FFF430F9();
  }
  sub_FFF005DC(uVar1);
 } while( true );
}

/* @@ 0xFFF43084 sub_FFF43084 | 6B | ghidra | callers(0):  */
void sub_FFF43084(void)
{
 do {
  sub_FFF5FB2F();
 } while( true );
}

/* @@ 0xFFF4308A sub_FFF4308A | 6B | ghidra | callers(0):  */
void sub_FFF4308A(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined4 extraout_R2;
 undefined4 extraout_R3;
 do {
  param_1 = sub_FFF5F679(param_1,param_2,param_3);
  param_2 = extraout_R2;
  param_3 = extraout_R3;
 } while( true );
}

/* @@ 0xFFF43090 sub_FFF43090 | 6B | ghidra | callers(0):  */
void sub_FFF43090(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined4 extraout_R2;
 undefined4 extraout_R3;
 undefined4 extraout_R4;
 do {
  param_1 = sub_FFF63D4F(param_1,param_2,param_3,param_4);
  param_2 = extraout_R2;
  param_3 = extraout_R3;
  param_4 = extraout_R4;
 } while( true );
}

/* @@ 0xFFF43096 sub_FFF43096 | 6B | ghidra | callers(0):  */
void sub_FFF43096(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined4 extraout_R2;
 undefined4 extraout_R3;
 undefined4 extraout_R4;
 do {
  param_1 = sub_FFF646A8(param_1,param_2,param_3,param_4);
  param_2 = extraout_R2;
  param_3 = extraout_R3;
  param_4 = extraout_R4;
 } while( true );
}

/* @@ 0xFFF4309C sub_FFF4309C | 32B | ghidra | callers(0):  */
void sub_FFF4309C(void)
{
 undefined4 uVar1;
 do {
  sub_FFF4311E();
  DAT_0000dae4 = DAT_0000dae4 | 0x40;
  sub_FFF43139();
  sub_FFF1A1FC();
  sub_FFF4311E();
  DAT_0000dae4 = DAT_0000dae4 & 0xbf;
  uVar1 = sub_FFF43139();
  sub_FFF005DC(uVar1);
 } while( true );
}

/* @@ 0xFFF430BC sub_FFF430BC | 37B | ghidra | callers(0):  */
void sub_FFF430BC(void)
{
 char cVar1;
 char cVar2;
 char cVar3;
 do {
  while( true ) {
   cVar1 = sub_FFF6D174();
   cVar2 = sub_FFF6E4E3();
   cVar3 = sub_FFF6F593();
   if (((cVar1 == '\0') || (cVar2 == '\0')) || (cVar3 == 0)) break;
   sub_FFF005DC((int)cVar3);
  }
  sub_FFF430F9();
 } while( true );
}

/* @@ 0xFFF430E1 sub_FFF430E1 | 24B | ghidra | callers(0):  */
void sub_FFF430E1(short param_1)
{
 byte bVar1;
 bVar1 = DAT_00087091;
 DAT_00087091 = bVar1 & 0xfe;
 sub_FFF00552();
 sub_FFF00BFB(param_1);
 return;
}

/* @@ 0xFFF430F9 sub_FFF430F9 | 37B | ghidra | callers(8): sub_FFF0C94B, sub_FFF1CC36, sub_FFF29139, sub_FFF4303D, sub_FFF4306A */
void sub_FFF430F9(void)
{
 byte bVar1;
 short sVar2;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 & 0xfd;
 sVar2 = DAT_00088198;
 DAT_00088196 = sVar2 + -1;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 | 2;
 return;
}

/* @@ 0xFFF4311E sub_FFF4311E | 27B | ghidra | callers(13): sub_FFF0911D, sub_FFF0B2CD, sub_FFF1CD23, sub_FFF411F8, sub_FFF42FFB */
undefined4 sub_FFF4311E(void)
{
 byte bVar1;
 undefined4 in_R1;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 & 0xfd;
 do {
  bVar1 = DAT_00087212;
 } while ((bVar1 & 2) != 0);
 return in_R1;
}

/* @@ 0xFFF43139 sub_FFF43139 | 29B | ghidra | callers(14): sub_FFF0911D, sub_FFF0B2CD, sub_FFF1C0A5, sub_FFF1CD23, sub_FFF4184B */
undefined4 sub_FFF43139(void)
{
 byte bVar1;
 undefined4 in_R1;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 | 2;
 bVar1 = DAT_00088194;
 DAT_00088194 = bVar1 | 1;
 return in_R1;
}

/* @@ 0xFFF43156 isr_default_rte | 2B | ghidra | callers(1): ? */
void isr_default_rte(void)
{
 return;
}

/* @@ 0xFFF43158 sub_FFF43158 | 24B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF43158(void)
{
 DAT_0000db69 = DAT_0000db69 & 0x9f | 0x80;
 DAT_0000da04._0_1_ = 0;
 sub_FFF43222();
 return;
}

/* @@ 0xFFF43170 sub_FFF43170 | 3B | ghidra | callers(1): sub_FFF43173 */
undefined4 sub_FFF43170(void)
{
 return 1;
}

/* @@ 0xFFF43173 sub_FFF43173 | 151B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF43173(void)
{
 bool bVar1;
 int iVar2;
 bool bVar3;
 iVar2 = sub_FFF43170();
 bVar1 = false;
 if (iVar2 == 0) {
  DAT_0000db69 = DAT_0000db69 | 0x80;
  DAT_0000da04._0_1_ = 0;
 }
 else if ((DAT_0000db69 & 0x80) == 0) {
  if ((DAT_0000042f & 0x20) != 0) {
   bVar1 = true;
  }
 }
 else if (0x13 < DAT_0000da04._0_1_) {
  DAT_0000db69 = DAT_0000db69 & 0x7f;
 }
 if ((DAT_0000da85 & 0x40) != 0) {
  if ((DAT_0000042f & 0x10) != 0) {
   DAT_0000da43._1_1_ = 0;
   DAT_0000db69 = DAT_0000db69 | 0x40;
   bVar3 = true;
   goto LAB_fff431fa;
  }
  bVar3 = (DAT_0000db69 & 0x40) != 0;
  if ((!bVar3) || ((byte)DAT_0000da43 < 0x14)) goto LAB_fff431fa;
 }
 DAT_0000db69 = DAT_0000db69 & 0xbf;
 bVar3 = false;
LAB_fff431fa:
 if ((!bVar3) && (bVar1)) {
  DAT_0000db69 = DAT_0000db69 | 0x20;
  return;
 }
 DAT_0000db69 = DAT_0000db69 & 0xdf;
 return;
}

/* @@ 0xFFF4320A sub_FFF4320A | 24B | ghidra | callers(1): sub_FFF43222 */
uint sub_FFF4320A(uint param_1,ushort *param_2)
{
 uint uVar1;
 uVar1 = sub_FFF1AB13(param_1 & 0xff,(ushort *)&DAT_fff8d130,param_2,3,1,1);
 return uVar1;
}

/* @@ 0xFFF43222 sub_FFF43222 | 59B | ghidra | callers(2): sub_FFF3CCE6, sub_FFF43158 */
void sub_FFF43222(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF4320A((uint)DAT_0000c419,(ushort *)&PTR_DAT_fff8d136);
 DAT_0000376a = (undefined2)uVar1;
 uVar1 = sub_FFF4320A((uint)DAT_0000c41a,(ushort *)&PTR_DAT_fff8d13c);
 DAT_0000376c = (short)uVar1;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF4325D sub_FFF4325D | 14B | ghidra | callers(1): sub_FFF41339 */
bool sub_FFF4325D(void)
{
 return (DAT_0000db69 & 0x20) != 0;
}

/* @@ 0xFFF4326B sub_FFF4326B | 24B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF4326B(void)
{
 DAT_0000b1ec = 0x180;
 DAT_0000db6a = 1;
 return;
}

/* @@ 0xFFF43283 sub_FFF43283 | 162B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF43283(void)
{
 byte bVar1;
 int iVar2;
 bVar1 = DAT_0000b5c5;
 if (1 < DAT_0000da18._0_1_) {
  DAT_0000da18._0_1_ = 0;
  if (((DAT_0000d5b7 == '\0') && (DAT_0000b5c5 != (byte)DAT_0000b1ec)) &&
   (iVar2 = sub_FFF43325('\x01',DAT_0000b5c5,(byte)DAT_0000b1ec), iVar2 != 0)) {
   DAT_0000b1ec._1_1_ = bVar1;
   sub_FFF43463();
   if (DAT_0000db6a == '\0') {
    sub_FFF24386();
   }
  }
  bVar1 = DAT_0000b5c4;
  if ((DAT_0000b5c4 != DAT_0000b1ec._0_1_) &&
   (iVar2 = sub_FFF43325('\0',DAT_0000b5c4,DAT_0000b1ec._0_1_), iVar2 != 0)) {
   DAT_0000b1ec._0_1_ = bVar1;
   sub_FFF4356F(bVar1);
   if (DAT_0000db6a == '\0') {
    sub_FFF24386();
   }
  }
  DAT_0000db6a = '\0';
 }
 return;
}

/* @@ 0xFFF43325 sub_FFF43325 | 250B | ghidra | callers(1): sub_FFF43283 */
undefined4 sub_FFF43325(char param_1,byte param_2,byte param_3)
{
 byte bVar1;
 bool bVar2;
 bVar2 = (DAT_0000d5a8 & 4) == 0;
 if ((bVar2) && ((DAT_0000d5a8 & 1) == 0)) {
  if (param_1 == '\0') {
   bVar1 = DAT_0000d616 & 0x80;
  }
  else {
   if (param_1 != '\x01') {
    return 1;
   }
   bVar1 = DAT_0000d616 & 0x40;
  }
  if (bVar1 == 0) {
   return 1;
  }
 }
 bVar1 = param_2 - param_3;
 if (param_2 <= param_3) {
  bVar1 = -bVar1;
 }
 if (9 < bVar1) {
  if ((!bVar2) || ((DAT_0000d5a8 & 1) != 0)) {
   DAT_0000d5a8 = DAT_0000d5a8 & 0xfb;
   sub_FFF24386();
   sub_FFF0A053();
   if ((DAT_0000d616 & 0x80) == 0) {
    DAT_0000b1ec._0_1_ = DAT_0000b5c4;
    sub_FFF4356F(DAT_0000b5c4);
   }
   if ((DAT_0000d616 & 0x40) == 0) {
    DAT_0000b1ec._1_1_ = DAT_0000b5c5;
    sub_FFF43463();
   }
  }
  if (param_1 == '\0') {
   if ((DAT_0000d616 & 0x80) != 0) {
    DAT_0000d616 = DAT_0000d616 & 0x7f;
    sub_FFF24386();
    DAT_0000b1ec._0_1_ = DAT_0000b5c4;
    sub_FFF4356F(DAT_0000b5c4);
   }
  }
  else if ((param_1 == '\x01') && ((DAT_0000d616 & 0x40) != 0)) {
   DAT_0000d616 = DAT_0000d616 & 0xbf;
   sub_FFF24386();
   DAT_0000b1ec._1_1_ = DAT_0000b5c5;
   sub_FFF43463();
  }
 }
 return 0;
}

/* @@ 0xFFF4341F sub_FFF4341F | 68B | ghidra | callers(2): sub_FFF0A053, sub_FFF0A07C */
void sub_FFF4341F(void)
{
 if ((DAT_0000d5a8 & 4) == 0) {
  if ((DAT_0000d616 & 0x80) == 0) {
   DAT_0000b1ec._0_1_ = DAT_0000b5c4;
   sub_FFF4356F(DAT_0000b5c4);
  }
  if ((DAT_0000d616 & 0x40) == 0) {
   DAT_0000b1ec._1_1_ = DAT_0000b5c5;
   sub_FFF43463();
   return;
  }
 }
 return;
}

/* @@ 0xFFF43463 sub_FFF43463 | 32B | ghidra | callers(5): sub_FFF3CAA2, sub_FFF3F511, sub_FFF43283, sub_FFF43325, sub_FFF4341F */
void sub_FFF43463(void)
{
 if (DAT_0000d5b7 != '\x01') {
  sub_FFF1871B();
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  sub_FFF34ED3();
 }
 sub_FFF34F20();
 return;
}

/* @@ 0xFFF43483 sub_FFF43483 | 33B | ghidra | callers(0):  */
void sub_FFF43483(uint param_1)
{
 uint uVar1;
 byte bVar2;
 uVar1 = (param_1 & 0xff) >> 4;
 bVar2 = sub_FFF10D4C();
 if (uVar1 != bVar2) {
  sub_FFF10D33((char)uVar1);
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
 }
 return;
}

/* @@ 0xFFF434A4 sub_FFF434A4 | 18B | ghidra | callers(0):  */
void sub_FFF434A4(undefined1 param_1)
{
 DAT_0000c19e = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF434B6 sub_FFF434B6 | 23B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF434B6(byte param_1)
{
 DAT_0000c0d1 = param_1;
 sub_FFF185E6((uint)param_1);
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF434CD sub_FFF434CD | 58B | ghidra | callers(2): sub_FFF107BA, sub_FFF3F28A */
void sub_FFF434CD(char param_1)
{
 int iVar1;
 if (param_1 != DAT_0000d5bc) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000d5bc = param_1;
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  iVar1 = sub_FFF3F726(DAT_0000d5e7);
  (&DAT_0000c2e1)[iVar1] = param_1;
 }
 return;
}

/* @@ 0xFFF43507 sub_FFF43507 | 59B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF43507(byte param_1)
{
 uint uVar1;
 uVar1 = ((uint)param_1 * 0x79 >> 8) * 5 + 300;
 if (uVar1 != DAT_0000c0d3) {
  DAT_0000c0d3 = (ushort)uVar1;
  sub_FFF1A79B();
  DAT_0000d5ab = DAT_0000d5ab | 0xc0;
  if ((DAT_000089c2 & 0x40) != 0) {
   sub_FFF05D04();
   return;
  }
 }
 return;
}

/* @@ 0xFFF43542 sub_FFF43542 | 20B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF43542(undefined1 param_1)
{
 DAT_0000c0d2 = param_1;
 sub_FFF18043();
 sub_FFF18062();
 sub_FFF18082();
 return;
}

/* @@ 0xFFF43556 sub_FFF43556 | 25B | ghidra | callers(0):  */
void sub_FFF43556(undefined1 param_1)
{
 DAT_0000d5bb = param_1;
 sub_FFF183BD();
 sub_FFF183D3();
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF4356F sub_FFF4356F | 29B | ghidra | callers(4): sub_FFF43283, sub_FFF43325, sub_FFF4341F, sub_FFF4440A */
void sub_FFF4356F(undefined1 param_1)
{
 sub_FFF43556(param_1);
 return;
}

/* @@ 0xFFF43573 sub_FFF43573 | 13B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF43573(void)
{
 _DAT_0000bf34 = 0;
 DAT_0000bf36 = 0;
 return;
}

/* @@ 0xFFF43580 sub_FFF43580 | 42B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF43580(void)
{
 DAT_0000db6e = DAT_0000bf34;
 DAT_00003700 = 0;
 DAT_00003702 = 0;
 _DAT_0000db6b = 0;
 DAT_0000db6d = 0;
 _DAT_0000db6f = 0;
 return;
}

/* @@ 0xFFF435AA sub_FFF435AA | 11B | ghidra | callers(70): sub_FFF070F8, sub_FFF07847, sub_FFF07938, sub_FFF07B3A, sub_FFF07C12 */
undefined1 sub_FFF435AA(void)
{
 return DAT_0000bf34;
}

/* @@ 0xFFF435B5 sub_FFF435B5 | 101B | ghidra | callers(9): sub_FFF07B3A, sub_FFF07CB4, sub_FFF07E0E, sub_FFF1C924, sub_FFF21EF0 */
void sub_FFF435B5(void)
{
 undefined1 *puVar1;
 bool bVar2;
 undefined1 *puVar3;
 int iVar4;
 sub_FFF3A18B();
 DAT_0000bf34 = 0;
 sub_FFF43768();
 puVar3 = &DAT_0000bbb9;
 puVar1 = &DAT_0000d3be;
 for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 _DAT_0000d407 = DAT_0000bc02;
 puVar1 = &DAT_0000bda3;
 puVar3 = &DAT_0000be03;
 for (iVar4 = 0x18; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF4384F(0);
 sub_FFF3EF09();
 if ((DAT_0000bc06 == '\0') || (bVar2 = sub_FFF4C9E2(), bVar2)) {
  return;
 }
 sub_FFF3EFFB('\x01');
 return;
}

/* @@ 0xFFF4361A sub_FFF4361A | 209B | ghidra | callers(2): sub_FFF383DE, sub_FFF4394F */
void sub_FFF4361A(void)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 undefined1 *puVar3;
 undefined4 *puVar4;
 int iVar5;
 sub_FFF3A18B();
 sub_FFF368A8();
 sub_FFF17D3C();
 sub_FFF238F8();
 sub_FFF1F5D7();
 sub_FFF0589B();
 sub_FFF6626B();
 sub_FFF6F173();
 sub_FFF688F6();
 sub_FFF3DA0B();
 sub_FFF34AA5();
 DAT_0000bc06 = DAT_0000bf33;
 if (DAT_0000bf33 != '\0') {
  sub_FFF3EFFB('\0');
 }
 DAT_0000bf34 = 1;
 sub_FFF43768();
 puVar3 = &DAT_0000d3be;
 puVar1 = &DAT_0000bbb9;
 for (iVar5 = 0x49; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 DAT_0000bc02 = _DAT_0000d407;
 puVar1 = &DAT_0000be03;
 puVar3 = &DAT_0000bda3;
 for (iVar5 = 0x18; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 DAT_0000d3be = DAT_0000d3be & 0x3f;
 _DAT_0000d407 = _DAT_0000d407 & 0xff1fffff;
 puVar1 = &DAT_fff9cc5d;
 puVar2 = &DAT_0000d3bf;
 for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 puVar4 = &DAT_0000d3bf;
 DAT_0000d3bf = *(undefined4 *)(&DAT_fff87614 + (uint)DAT_0000bf35 * 4);
 puVar2 = &DAT_0000d3e3;
 for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar2 = *(undefined1 *)puVar4;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
  puVar4 = (undefined4 *)((int)puVar4 + 1);
 }
 sub_FFF4384F(1);
 sub_FFF3EF09();
 sub_FFF3C2D6();
 sub_FFF3C0ED(0);
 return;
}

/* @@ 0xFFF436EB sub_FFF436EB | 11B | ghidra | callers(1): sub_FFF25296 */
undefined1 sub_FFF436EB(void)
{
 return DAT_0000bf35;
}

/* @@ 0xFFF436F6 sub_FFF436F6 | 58B | ghidra | callers(3): sub_FFF223EC, sub_FFF23B13, sub_FFF3A7DD */
void sub_FFF436F6(uint param_1)
{
 undefined4 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 DAT_0000bf35 = sub_FFF1AC5E(DAT_0000bf35,0,9,param_1 & 0xff);
 DAT_0000d3bf = *(undefined4 *)(&DAT_fff87614 + (uint)DAT_0000bf35 * 4);
 puVar2 = &DAT_0000d3bf;
 puVar1 = &DAT_0000d3e3;
 for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = *(undefined1 *)puVar2;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 sub_FFF4384F(DAT_0000bf34);
 sub_FFF3EF09();
 return;
}

/* @@ 0xFFF43730 sub_FFF43730 | 56B | ghidra | callers(1): sub_FFF43863 */
void sub_FFF43730(void)
{
 sub_FFF44799();
 _DAT_0000db6d = 0x101;
 _DAT_0000db6f = 0;
 DAT_00003700 = 0;
 sub_FFF19602(10);
 sub_FFF34B6D();
 sub_FFF34CA3();
 DAT_0000d5ab = DAT_0000d5ab | 0xe0;
 return;
}

/* @@ 0xFFF43768 sub_FFF43768 | 93B | ghidra | callers(6): sub_FFF107BA, sub_FFF21A70, sub_FFF4184B, sub_FFF435B5, sub_FFF4361A */
void sub_FFF43768(void)
{
 DAT_00003700 = 0;
 if (DAT_0000db6d != '\0') {
  _DAT_0000db6d = 0;
  DAT_0000db6c = 0;
  if (DAT_0000bf34 == '\0') {
   sub_FFF44847();
   DAT_0000d5b0 = 0;
   DAT_0000db70 = 1;
   DAT_0000da2a = 0x19;
   sub_FFF19602(10);
  }
  DAT_0000d5ab = DAT_0000d5ab | 0xe0;
 }
 return;
}

/* @@ 0xFFF437C5 sub_FFF437C5 | 42B | ghidra | callers(1): sub_FFF37E22 */
void sub_FFF437C5(void)
{
 DAT_00003700 = 0;
 if (DAT_0000bf34 != '\0') {
  DAT_0000db6e = DAT_0000bf36;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x60;
 return;
}

/* @@ 0xFFF437EF sub_FFF437EF | 9B | ghidra | callers(2): sub_FFF24D59, sub_FFF25296 */
undefined1 sub_FFF437EF(void)
{
 return DAT_0000db6c;
}

/* @@ 0xFFF437F8 sub_FFF437F8 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF437F8(void)
{
 return DAT_0000db6e;
}

/* @@ 0xFFF43801 sub_FFF43801 | 41B | ghidra | callers(1): sub_FFF43863 */
void sub_FFF43801(void)
{
 if ((DAT_0000db70 != '\0') && (DAT_0000da2a == '\0')) {
  DAT_0000db70 = '\0';
  DAT_0000d5ab = DAT_0000d5ab | 0x70;
 }
 return;
}

/* @@ 0xFFF4382A sub_FFF4382A | 28B | ghidra | callers(21): sub_FFF0AE2F, sub_FFF0AE55, sub_FFF1268F, sub_FFF18437, sub_FFF1876A */
char sub_FFF4382A(char param_1)
{
 char cVar1;
 cVar1 = DAT_0000db6d;
 if ((DAT_0000db6d == '\0') && (param_1 != '\0')) {
  cVar1 = DAT_0000db70;
 }
 return cVar1;
}

/* @@ 0xFFF43846 sub_FFF43846 | 9B | ghidra | callers(2): sub_FFF34BE3, sub_FFF34DB4 */
undefined1 sub_FFF43846(void)
{
 return DAT_0000db70;
}

/* @@ 0xFFF4384F sub_FFF4384F | 20B | ghidra | callers(3): sub_FFF435B5, sub_FFF4361A, sub_FFF436F6 */
void sub_FFF4384F(undefined1 param_1)
{
 DAT_0000db6e = param_1;
 DAT_0000db6c = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return;
}

/* @@ 0xFFF43863 sub_FFF43863 | 236B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF43863(void)
{
 bool bVar2;
 int iVar1;
 char cVar3;
 sub_FFF43801();
 if (((DAT_0000bf36 == '\0') || (bVar2 = sub_FFF68CCA(), bVar2)) ||
  (iVar1 = sub_FFF19861(), iVar1 != 0)) goto LAB_fff4394b;
 if (((DAT_0000bf36 != '\0') &&
   ((iVar1 = sub_FFF36DD6(), iVar1 == 0 || (iVar1 = sub_FFF36E17(), iVar1 != 0)))) &&
  (cVar3 = sub_FFF05B29(), cVar3 == '\0')) {
  if (DAT_0000db6c != '\0') {
   DAT_00003700 = 0;
  }
  cVar3 = sub_FFF435AA();
  if (cVar3 == '\0') {
   if (DAT_0000db6d == '\0') {
    if (((DAT_0000d5a8 & 0x40) != 0) || ((DAT_0000d5a8 & 0x80) != 0)) {
     DAT_00003700 = 0;
    }
    if (0x513 < DAT_00003700) {
     sub_FFF43730();
     return;
    }
   }
   else {
    if (DAT_0000db6f == '\x01') {
     if (DAT_0000d5b0 != '\0') {
      DAT_0000db6f = 2;
      DAT_00003700 = 0;
      return;
     }
LAB_fff4394b:
     sub_FFF43768();
     return;
    }
    if (DAT_0000db6f == '\x02') {
     if (0x3d < DAT_00003700) goto LAB_fff4394b;
    }
    else if (DAT_0000db6f == '\x03') {
     if (0x7c < DAT_00003700) goto LAB_fff4394b;
    }
    else if (0xb < DAT_00003700) {
     DAT_00003700 = 0;
     DAT_0000db6f = 1;
     return;
    }
   }
  }
 }
 return;
}

/* @@ 0xFFF4394F sub_FFF4394F | 217B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF4394F(void)
{
 bool bVar2;
 int iVar1;
 byte bVar3;
 if ((DAT_0000bf36 == '\0') || (DAT_0000db6e == '\0')) {
  _DAT_0000db6b = 0;
 }
 else {
  bVar2 = sub_FFF68CCA();
  if ((bVar2) ||
   (((iVar1 = sub_FFF19861(), iVar1 != 0 || (bVar3 = sub_FFF407D2(), bVar3 == 0)) ||
    (DAT_0000db6c != '\0')))) {
   _DAT_0000db6b = _DAT_0000db6b & 0xff;
   return;
  }
  if ((DAT_0000db6b == '\0') || (DAT_0000d5b0 == '\0')) {
   DAT_00003702 = 0;
   _DAT_0000db6b = 0x100;
   return;
  }
  if (0x7d < DAT_00003702) {
   sub_FFF3A18B();
   sub_FFF368A8();
   sub_FFF3C31E();
   sub_FFF11A3B();
   sub_FFF1EC80('\x02');
   DAT_0000aafc = DAT_0000aafc | 2;
   sub_FFF448A2();
   if (DAT_0000bf34 == '\0') {
    sub_FFF4361A();
   }
   DAT_0000db6d = 0;
   _DAT_0000db6b = CONCAT11(DAT_0000db6b,1);
   sub_FFF05BD0(0x1b);
   return;
  }
  if ((DAT_0000db6f != '\x03') && (0xc < DAT_00003702)) {
   DAT_00003700 = 0;
   DAT_0000db6f = 3;
   return;
  }
 }
 return;
}

/* @@ 0xFFF43A28 sub_FFF43A28 | 23B | ghidra | callers(5): sub_FFF1268F, sub_FFF35534, sub_FFF35D6D, sub_FFF36100, sub_FFF4184B */
undefined1 sub_FFF43A28(void)
{
 undefined1 uVar1;
 uVar1 = 0x1b;
 if (DAT_0000db6d == '\0') {
  uVar1 = DAT_0000d5e9;
 }
 return uVar1;
}

/* @@ 0xFFF43A3F sub_FFF43A3F | 23B | ghidra | callers(3): sub_FFF36059, sub_FFF36083, sub_FFF360BE */
undefined1 sub_FFF43A3F(void)
{
 undefined1 uVar1;
 uVar1 = 0x1b;
 if (DAT_0000db6d == '\0') {
  uVar1 = DAT_0000d5e7;
 }
 return uVar1;
}

/* @@ 0xFFF43A56 sub_FFF43A56 | 25B | ghidra | callers(9): sub_FFF1268F, sub_FFF1871B, sub_FFF18866, sub_FFF18D60, sub_FFF34C79 */
byte sub_FFF43A56(void)
{
 byte bVar1;
 bVar1 = 7;
 if (DAT_0000db6d == '\0') {
  bVar1 = DAT_0000d5f2 & 0xf;
 }
 return bVar1;
}

/* @@ 0xFFF43A6F sub_FFF43A6F | 25B | ghidra | callers(3): sub_FFF35D9B, sub_FFF35F20, sub_FFF36295 */
byte sub_FFF43A6F(void)
{
 byte bVar1;
 bVar1 = 7;
 if (DAT_0000db6d == '\0') {
  bVar1 = DAT_0000d5eb & 0xf;
 }
 return bVar1;
}

/* @@ 0xFFF43A88 sub_FFF43A88 | 28B | ghidra | callers(2): sub_FFF1268F, sub_FFF34C79 */
byte sub_FFF43A88(void)
{
 byte bVar1;
 if (DAT_0000db6d == '\0') {
  bVar1 = DAT_0000d5f2 >> 4;
 }
 else {
  bVar1 = 0;
 }
 return bVar1;
}

/* @@ 0xFFF43AA4 sub_FFF43AA4 | 209B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF43AA4(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000db80 = 0;
 DAT_0000db81 = 0;
 DAT_0000db82 = 0;
 puVar1 = &DAT_0000db72;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000db96;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000db86;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000db8e;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000db9e;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dba6;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbae;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF43B75();
 DAT_0000e9e2 = DAT_0000e9e2 & 0x4b;
 DAT_0000e9e3 = DAT_0000e9e3 & 0xf8;
 DAT_0000db83 = DAT_0000db83 & 7;
 DAT_0000db84 = DAT_0000db84 & 0x7f;
 DAT_0000db7f = DAT_0000db7f & 0x1f;
 DAT_0000db85 = 1;
 DAT_0000dbbe = 0;
 DAT_0000e9e7 = DAT_0000e9e7 | 0xc0;
 return;
}

/* @@ 0xFFF43B75 sub_FFF43B75 | 14B | ghidra | callers(2): sub_FFF43AA4, sub_FFF43DFA */
void sub_FFF43B75(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dbb6;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF43B83 sub_FFF43B83 | 30B | ghidra | callers(1): sub_FFF4ED2A */
void sub_FFF43B83(void)
{
 sub_FFF4E033(&DAT_0000db96);
 sub_FFF4E06B(&DAT_0000db8e);
 sub_FFF4E0A5(&DAT_0000db86);
 return;
}

/* @@ 0xFFF43BA1 sub_FFF43BA1 | 13B | ghidra | callers(0):  */
void sub_FFF43BA1(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000db72;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF43BAE sub_FFF43BAE | 42B | ghidra | callers(1): sub_FFF4EB2B */
void sub_FFF43BAE(void)
{
 char cVar1;
 cVar1 = sub_FFF4EE84();
 if (cVar1 == '\x02') {
  cVar1 = sub_FFF4EE8D();
 }
 else {
  cVar1 = -1;
 }
 sub_FFF45086(cVar1);
 return;
}

/* @@ 0xFFF43BC1 sub_FFF43BC1 | 417B | ghidra | callers(1): sub_FFF4EB2B */
void sub_FFF43BC1(void)
{
 sub_FFF43BC7();
 sub_FFF43C4F();
 return;
}

/* @@ 0xFFF43BC7 sub_FFF43BC7 | 160B | ghidra | callers(1): sub_FFF43BC1 */
void sub_FFF43BC7(void)
{
 int iVar1;
 byte bVar2;
 if ((DAT_0000e9e0 & 8) == 0) {
  DAT_0000db80 = DAT_0000db80 & 0x7f;
  iVar1 = sub_FFF4DE55();
  if (iVar1 == 0) {
   DAT_0000db80 = DAT_0000db80 & 0xbf;
  }
  else {
   DAT_0000db80 = DAT_0000db80 | 0x40;
  }
  bVar2 = sub_FFF4DE11();
  if ((bVar2 & 1) == 0) {
   DAT_0000db80 = DAT_0000db80 & 0xdf;
  }
  else {
   DAT_0000db80 = DAT_0000db80 | 0x20;
  }
  bVar2 = sub_FFF4DE1B();
  if ((bVar2 & 1) == 0) {
   DAT_0000db80 = DAT_0000db80 & 0xf7;
  }
  else {
   DAT_0000db80 = DAT_0000db80 | 8;
  }
  DAT_0000db80 = DAT_0000db80 & 0xf8;
  if ((DAT_0000db7f & 0x40) != 0) {
   DAT_0000db80 = DAT_0000db80 | 6;
  }
 }
 else {
  DAT_0000db80 = 0x57;
 }
 sub_FFF44F8B(DAT_0000db80);
 sub_FFF44FA2(DAT_0000db81);
 sub_FFF44FBA(DAT_0000db82);
 return;
}

/* @@ 0xFFF43C4F sub_FFF43C4F | 411B | ghidra | callers(0):  */
void sub_FFF43C4F(void)
{
 int iVar1;
 char *pcVar2;
 char *pcVar3;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 int iVar7;
 char acStack_2c [8];
 char acStack_24 [7];
 char local_1d;
 char acStack_1c [8];
 iVar7 = 0;
 iVar1 = sub_FFF4DE55();
 pcVar2 = acStack_2c;
 pcVar3 = acStack_2c;
 iVar6 = 0;
 if (iVar1 == 0) {
  puVar5 = &DAT_fff9cca5;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *puVar5;
   pcVar2 = pcVar2 + 1;
   puVar5 = puVar5 + 1;
  }
  pcVar2 = acStack_24;
  pcVar3 = &DAT_fff9cca5;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 else if ((DAT_0000db7f & 0x40) == 0) {
  iVar1 = sub_FFF7B5FB(&DAT_0000db86,&DAT_fff9cca5,8);
  if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB(&DAT_0000db86,&DAT_fff9cc91,8), iVar1 != 0)) {
   iVar7 = 1;
  }
  iVar1 = sub_FFF7B5FB(&DAT_0000db8e,&DAT_fff9cca5,8);
  if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB(&DAT_0000db8e,&DAT_fff9cc91,8), iVar1 != 0)) {
   iVar6 = 1;
  }
  pcVar2 = acStack_2c;
  pcVar3 = acStack_2c;
  pcVar4 = acStack_2c;
  if ((iVar6 + iVar7 == 2) || (iVar6 + iVar7 == 0)) {
   pcVar2 = acStack_24;
   pcVar3 = &DAT_0000db8e;
   for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
   }
   puVar5 = &DAT_0000db86;
   for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar4 = *puVar5;
    pcVar4 = pcVar4 + 1;
    puVar5 = puVar5 + 1;
   }
  }
  else {
   pcVar4 = acStack_24;
   if (iVar7 == 0) {
    pcVar2 = &DAT_0000db8e;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar4 = *pcVar2;
     pcVar4 = pcVar4 + 1;
     pcVar2 = pcVar2 + 1;
    }
    puVar5 = &DAT_0000db8e;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar3 = *puVar5;
     pcVar3 = pcVar3 + 1;
     puVar5 = puVar5 + 1;
    }
   }
   else {
    pcVar3 = &DAT_0000db86;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar4 = *pcVar3;
     pcVar4 = pcVar4 + 1;
     pcVar3 = pcVar3 + 1;
    }
    puVar5 = &DAT_0000db86;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar2 = *puVar5;
     pcVar2 = pcVar2 + 1;
     puVar5 = puVar5 + 1;
    }
   }
  }
  if (local_1d == 'G') {
   local_1d = ' ';
  }
 }
 else {
  pcVar2 = acStack_24;
  pcVar4 = &DAT_0000dbae;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *pcVar4;
   pcVar2 = pcVar2 + 1;
   pcVar4 = pcVar4 + 1;
  }
  puVar5 = &DAT_0000dba6;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar3 = *puVar5;
   pcVar3 = pcVar3 + 1;
   puVar5 = puVar5 + 1;
  }
 }
 if ((DAT_0000db7f & 0x40) == 0) {
  iVar1 = sub_FFF7B5FB(&DAT_0000db96,&DAT_fff9cc89,8);
  if ((iVar1 == 0) || (iVar1 = sub_FFF7B5FB(&DAT_0000db96,&DAT_fff9cc91,8), iVar1 == 0)) {
   pcVar2 = acStack_1c;
   pcVar3 = &DAT_fff9cc89;
   for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
   }
  }
  else {
   pcVar2 = acStack_1c;
   pcVar3 = &DAT_0000db96;
   for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
   }
  }
 }
 else {
  pcVar2 = acStack_1c;
  pcVar3 = &DAT_0000db9e;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 pcVar2 = acStack_2c;
 pcVar3 = &DAT_0001168c;
 pcVar4 = acStack_1c;
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *pcVar3 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
 pcVar3 = &DAT_00011694;
 pcVar4 = acStack_24;
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *pcVar3 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
 puVar5 = &DAT_0001169c;
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *puVar5 = *pcVar2;
  puVar5 = puVar5 + 1;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF44FD2(acStack_2c);
 sub_FFF44FFF(acStack_24);
 sub_FFF4502C(acStack_1c);
 sub_FFF45059(&DAT_0000db72);
 return;
}

/* @@ 0xFFF43DEA sub_FFF43DEA | 25B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF43DEA(void)
{
 bool bVar1;
 bVar1 = sub_FFF45E18();
 if (bVar1) {
  sub_FFF4DE08();
  sub_FFF45E26();
  return;
 }
 return;
}

/* @@ 0xFFF43DFA sub_FFF43DFA | 360B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC | strings:          */
void sub_FFF43DFA(void)
{
 bool bVar2;
 bool bVar3;
 int iVar1;
 byte bVar4;
 bVar2 = sub_FFF45D9C();
 if (bVar2) {
  sub_FFF45DAA();
  bVar2 = sub_FFF45457();
  if (bVar2) {
   DAT_0000e9e1 = DAT_0000e9e1 | 0x10;
  }
  else if ((DAT_0000e9e2 & 0x40) == 0) {
   DAT_0000e9e3 = DAT_0000e9e3 & 0xfe;
   sub_FFF6D983();
  }
  else {
   DAT_0000e9e3 = DAT_0000e9e3 & 0xfe;
   DAT_0000e9e2 = DAT_0000e9e2 & 0x4f;
   sub_FFF43B75();
   sub_FFF4550F();
   sub_FFF45DE1();
   sub_FFF4AF8A();
   sub_FFF4B6C2();
   sub_FFF6D983();
   sub_FFF3D4AC(&DAT_0000e9e4,&DAT_0000e9f4,(DAT_0000e9e1 & 8) != 0);
   bVar3 = sub_FFF45449();
   if (bVar3) {
    bVar3 = (DAT_0000e9e1 & 8) == 0;
    if ((((!bVar3) && (DAT_0000c347 != '\0')) && ((DAT_000089c2 & 0x80) == 0)) &&
     (iVar1 = sub_FFF19861(), iVar1 == 0)) {
     if (((DAT_0000e9e4 & 7) == 1) || ((DAT_0000e9e4 & 7) == 2)) {
      bVar4 = 0x18;
     }
     else if ((DAT_0000c347 == '\x02') &&
         ((iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_0000ea10,8), iVar1 == 0 &&
         (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,"        ",8), iVar1 != 0)))) {
      bVar4 = 0x1c;
     }
     else {
      bVar4 = 0x17;
     }
     sub_FFF05BD0(bVar4);
    }
   }
   else {
    bVar3 = false;
   }
   if ((DAT_0000e9e1 & 0x10) != 0) {
    DAT_0000e9e1 = DAT_0000e9e1 & 0xe7;
    if (bVar3) {
     DAT_0000d618 = DAT_0000d618 | 0x80;
    }
    else {
     DAT_0000d618 = DAT_0000d618 & 0x7f;
    }
   }
  }
  if (bVar2) {
   DAT_0000e9e2 = DAT_0000e9e2 | 0x40;
  }
  else {
   DAT_0000e9e2 = DAT_0000e9e2 & 0xbf;
  }
  sub_FFF45FDF();
 }
 sub_FFF44563();
 return;
}

/* @@ 0xFFF43F29 sub_FFF43F29 | 25B | ghidra | callers(2): sub_FFF43F71, sub_FFF44187 */
bool sub_FFF43F29(void)
{
 undefined4 uVar1;
 int iVar2;
 uVar1 = sub_FFF4604C();
 iVar2 = sub_FFF4490E((char)uVar1);
 if (iVar2 == 0) {
  sub_FFF44785();
 }
 return iVar2 != 0;
}

/* @@ 0xFFF43F42 sub_FFF43F42 | 47B | ghidra | callers(0):  */
void sub_FFF43F42(void)
{
 bool bVar1;
 bVar1 = sub_FFF454E8();
 if (!bVar1) {
  bVar1 = sub_FFF454F7();
  if (!bVar1) {
   DAT_0000db83 = DAT_0000db83 | 0x80;
   DAT_0000e9e4 = sub_FFF45491();
   return;
  }
  DAT_0000e9e4 = 0;
 }
 return;
}

/* @@ 0xFFF43F71 sub_FFF43F71 | 68B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF43F71(void)
{
 bool bVar1;
 bVar1 = sub_FFF45DBC();
 if (bVar1) {
  sub_FFF45DCA();
  bVar1 = sub_FFF43F29();
  if (!bVar1) {
   sub_FFF43F42();
   return;
  }
 }
 return;
}

/* @@ 0xFFF43F86 sub_FFF43F86 | 61B | ghidra | callers(1): sub_FFF44187 */
void sub_FFF43F86(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000ea08;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000ea00;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000ea10;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000e9f4;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000e9e2 = DAT_0000e9e2 | 4;
 return;
}

/* @@ 0xFFF43FC3 sub_FFF43FC3 | 452B | ghidra | callers(1): sub_FFF44187 */
void sub_FFF43FC3(void)
{
 int iVar1;
 byte *pbVar2;
 char *pcVar3;
 char cVar5;
 bool bVar6;
 undefined1 *puVar4;
 byte *pbVar7;
 char acStack_28 [12];
 byte abStack_1c [8];
 byte abStack_14 [8];
 byte abStack_c [8];
 sub_FFF454AC(abStack_14);
 sub_FFF454B7(abStack_1c);
 sub_FFF454C2(abStack_c);
 sub_FFF454CD(acStack_28);
 iVar1 = sub_FFF7B5FB((char *)abStack_14,&DAT_fff9cca5,8);
 if (iVar1 == 0) {
  pbVar2 = abStack_14;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = 0x20;
   pbVar2 = pbVar2 + 1;
  }
 }
 iVar1 = sub_FFF7B5FB((char *)abStack_1c,&DAT_fff9cca5,8);
 if (iVar1 == 0) {
  pbVar2 = abStack_1c;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = 0x20;
   pbVar2 = pbVar2 + 1;
  }
 }
 iVar1 = sub_FFF442F7(abStack_14,8);
 if (((iVar1 != 0) || (iVar1 = sub_FFF442F7(abStack_1c,8), iVar1 != 0)) ||
  (iVar1 = sub_FFF442F7(abStack_c,8), iVar1 != 0)) {
  pcVar3 = acStack_28;
  pbVar2 = abStack_14;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = 0x20;
   pbVar2 = pbVar2 + 1;
  }
  pbVar2 = abStack_1c;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = 0x20;
   pbVar2 = pbVar2 + 1;
  }
  pbVar2 = abStack_c;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = 0x20;
   pbVar2 = pbVar2 + 1;
  }
  for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar3 = 0x20;
   pcVar3 = pcVar3 + 1;
  }
  sub_FFF45DCA();
  DAT_0000e9e4 = 0;
 }
 iVar1 = sub_FFF7B5FB(&DAT_0000ea22,(char *)abStack_c,8);
 if ((iVar1 == 0) && (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_fff9cc91,8), iVar1 != 0)) {
  DAT_0000db7f = DAT_0000db7f & 0x7f;
  cVar5 = sub_FFF4DE97();
  if ((cVar5 != '\0') && ((DAT_0000e9e1 & 0x80) == 0)) {
   bVar6 = sub_FFF454E8();
   if (((!bVar6) && ((DAT_0000e9e4 & 7) == 0)) && ((DAT_0000e9e4 & 0x40) == 0)) {
    iVar1 = sub_FFF7B5FB(acStack_28,&DAT_fff9cc91,8);
    if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB(acStack_28,&DAT_fff9cc89,8), iVar1 != 0)) {
     sub_FFF365D4();
     pcVar3 = acStack_28;
     DAT_0000db7f = DAT_0000db7f | 0x80;
     puVar4 = &DAT_0000db9e;
     for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar4 = *pcVar3;
      puVar4 = puVar4 + 1;
      pcVar3 = pcVar3 + 1;
     }
     pbVar2 = &DAT_0000dba6;
     pbVar7 = abStack_1c;
     for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
      *pbVar2 = *pbVar7;
      pbVar2 = pbVar2 + 1;
      pbVar7 = pbVar7 + 1;
     }
     pbVar2 = &DAT_0000dbae;
     pbVar7 = abStack_14;
     for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
      *pbVar2 = *pbVar7;
      pbVar2 = pbVar2 + 1;
      pbVar7 = pbVar7 + 1;
     }
    }
   }
  }
 }
 pbVar2 = &DAT_0000dbb6;
 pbVar7 = abStack_c;
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *pbVar2 = *pbVar7;
  pbVar2 = pbVar2 + 1;
  pbVar7 = pbVar7 + 1;
 }
 bVar6 = sub_FFF454E8();
 pcVar3 = acStack_28;
 if (!bVar6) {
  pbVar2 = &DAT_0000ea08;
  pbVar7 = abStack_14;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = *pbVar7;
   pbVar2 = pbVar2 + 1;
   pbVar7 = pbVar7 + 1;
  }
  pbVar2 = &DAT_0000ea00;
  pbVar7 = abStack_1c;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = *pbVar7;
   pbVar2 = pbVar2 + 1;
   pbVar7 = pbVar7 + 1;
  }
  pbVar2 = &DAT_0000ea10;
  pbVar7 = abStack_c;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pbVar2 = *pbVar7;
   pbVar2 = pbVar2 + 1;
   pbVar7 = pbVar7 + 1;
  }
  puVar4 = &DAT_0000e9f4;
  for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar4 = *pcVar3;
   puVar4 = puVar4 + 1;
   pcVar3 = pcVar3 + 1;
  }
  DAT_0000e9e2 = DAT_0000e9e2 | 4;
 }
 DAT_0000db83 = DAT_0000db83 | 0x40;
 sub_FFF45FD5();
 return;
}

/* @@ 0xFFF44187 sub_FFF44187 | 90B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF44187(void)
{
 bool bVar1;
 char cVar2;
 bVar1 = sub_FFF45DD3();
 if (bVar1) {
  DAT_00003fcc = 500;
  sub_FFF45DE1();
  cVar2 = sub_FFF45FCC();
  if (cVar2 == '\0') {
   bVar1 = sub_FFF454F7();
   if (bVar1) {
    bVar1 = sub_FFF454E8();
    if ((!bVar1) && (bVar1 = sub_FFF43F29(), !bVar1)) {
     sub_FFF6F48C();
     sub_FFF43F86();
     goto LAB_fff441da;
    }
   }
   else {
    bVar1 = sub_FFF43F29();
    if (!bVar1) {
     bVar1 = sub_FFF454E8();
     if (!bVar1) {
      sub_FFF6F48C();
     }
     sub_FFF43FC3();
LAB_fff441da:
     sub_FFF4A55E('\0');
     return;
    }
   }
  }
 }
 return;
}

/* @@ 0xFFF441E1 sub_FFF441E1 | 48B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF441E1(void)
{
 bool bVar1;
 bVar1 = sub_FFF45DEA();
 if ((bVar1) && (DAT_0000e9cc == '\0')) {
  sub_FFF45DF8();
  DAT_0000db83 = DAT_0000db83 | 0x10;
  bVar1 = sub_FFF45457();
  if (bVar1) {
   DAT_0000e9e3 = DAT_0000e9e3 | 1;
  }
 }
 return;
}

/* @@ 0xFFF44211 sub_FFF44211 | 21B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF44211(void)
{
 bool bVar1;
 bVar1 = sub_FFF45E01();
 if (bVar1) {
  sub_FFF45E0F();
  DAT_0000db83 = DAT_0000db83 | 0x20;
 }
 return;
}

/* @@ 0xFFF44226 sub_FFF44226 | 156B | ghidra | callers(1): sub_FFF442C2 */
void sub_FFF44226(void)
{
 bool bVar1;
 char cVar3;
 char cVar4;
 int iVar2;
 cVar3 = sub_FFF4EE84();
 bVar1 = false;
 if (((DAT_0000e9e4 & 8) == 0) && (cVar3 != '\0')) {
  if (cVar3 == '\x02') {
   cVar3 = sub_FFF4EE8D();
   cVar4 = sub_FFF45506();
   if (cVar3 != cVar4) goto LAB_fff4429f;
  }
  else {
   if (cVar3 == '\x01') {
    if (((DAT_0000e9e4 & 0x20) != 0) &&
     (iVar2 = sub_FFF7B5FB(&DAT_0000db96,&DAT_0000ea10,8), iVar2 == 0)) {
     bVar1 = true;
    }
    iVar2 = sub_FFF7B5FB(&DAT_0000db72,&DAT_0000dbb6,8);
    if ((iVar2 == 0) && (iVar2 = sub_FFF7B5FB(&DAT_0000db72,&DAT_fff9cc91,0xc), iVar2 != 0))
    goto LAB_fff442a9;
   }
   if (!bVar1) {
LAB_fff4429f:
    DAT_0000e9e2 = DAT_0000e9e2 & 0x7f;
    return;
   }
  }
 }
LAB_fff442a9:
 DAT_0000e9e2 = DAT_0000e9e2 | 0x80;
 iVar2 = sub_FFF36DD6();
 if (iVar2 == 0) {
  return;
 }
 sub_FFF6F48C();
 return;
}

/* @@ 0xFFF442C2 sub_FFF442C2 | 53B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
int sub_FFF442C2(void)
{
 bool bVar1;
 char cVar2;
 if ((DAT_0000db83 & 0xf8) != 0) {
  DAT_0000db83 = DAT_0000db83 & 7;
  bVar1 = sub_FFF45457();
  if ((bVar1) && (DAT_0000e9cc == '\0')) {
   sub_FFF44226();
  }
  else {
   DAT_0000e9e2 = DAT_0000e9e2 & 0x7f;
  }
 }
 cVar2 = sub_FFF4475F();
 return (int)cVar2;
}

/* @@ 0xFFF442F7 sub_FFF442F7 | 48B | ghidra | callers(2): sub_FFF43FC3, sub_FFF48087 */
undefined4 sub_FFF442F7(byte *param_1,uint param_2)
{
 byte bVar1;
 int iVar2;
 iVar2 = 0;
 while( true ) {
  if ((int)(param_2 & 0xff) <= iVar2) {
   return 0;
  }
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  if (((bVar1 != 0x20) && ((bVar1 < 0x2f || (0x39 < bVar1)))) &&
   ((bVar1 < 0x41 || (0x5a < bVar1)))) break;
  iVar2 = iVar2 + 1;
 }
 return 1;
}

/* @@ 0xFFF44327 sub_FFF44327 | 65B | ghidra | callers(2): sub_FFF44368, sub_FFF4655C */
void sub_FFF44327(int param_1)
{
 byte bVar1;
 undefined2 uVar2;
 byte local_c [2];
 byte local_a;
 byte abStack_8 [4];
 uVar2 = 0x4333;
 sub_FFF395DA(local_c);
 bVar1 = local_a;
 local_a = local_c[0];
 local_c[0] = bVar1;
 sub_FFF5CBFC((byte *)(param_1 + 0x28),(byte *)(param_1 + 0x2b),local_c,abStack_8,
       CONCAT22(DAT_0000c338 * -5,uVar2));
 *(undefined4 *)(param_1 + 0x24) = DAT_0000084c;
 return;
}

/* @@ 0xFFF44368 sub_FFF44368 | 162B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF44368(void)
{
 if ((DAT_0000e9e2 & 4) == 0) {
  return;
 }
 DAT_0000e9e2 = DAT_0000e9e2 & 0xfb;
 sub_FFF44327(0xe9f4);
 sub_FFF582CB();
 sub_FFF468B8();
 DAT_0000e9d4 = 0;
 sub_FFF4AFA7();
 sub_FFF4440A();
 sub_FFF444B6();
 sub_FFF4E38A();
 sub_FFF4B6C2();
 sub_FFF46A6C();
 DAT_0000e9e7 = DAT_0000e9e7 & 0x7f;
 sub_FFF6D976();
 sub_FFF6DA17(DAT_0000e9e4);
 sub_FFF6DA20(&DAT_0000e9f4);
 sub_FFF6DA2D(&DAT_0000ea00);
 sub_FFF6DA3A(&DAT_0000ea08);
 sub_FFF6DA47(&DAT_0000ea10);
 sub_FFF6DA54(DAT_0000ea18);
 sub_FFF6DA5D(&DAT_0000ea1c);
 sub_FFF6DA6A(&DAT_0000ea1f);
 sub_FFF06F43();
 return;
}

/* @@ 0xFFF4440A sub_FFF4440A | 172B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF4440A(void)
{
 int iVar1;
 bool bVar2;
 if ((DAT_0000e9e4 & 8) == 0) {
  if ((DAT_0000e9e2 & 0x20) != 0) {
   DAT_0000e9e2 = DAT_0000e9e2 & 0xdf;
  }
 }
 else {
  iVar1 = sub_FFF19861();
  if ((iVar1 == 0) && ((DAT_0000e9e2 & 0x20) == 0)) {
   DAT_0000e9e2 = DAT_0000e9e2 | 0x20;
   if (DAT_0000d5bb < DAT_0000c346) {
    sub_FFF4356F(DAT_0000c346);
    DAT_0000d616 = DAT_0000d616 | 0x80;
   }
   if (DAT_0000d5bd != -1) {
    DAT_0000d5ab = DAT_0000d5ab | 0x40;
    DAT_0000d616 = DAT_0000d616 | 0x40;
    DAT_0000d5bd = -1;
   }
   if (0x2a < DAT_0000d5be) {
    DAT_0000d5be = 0x2a;
    sub_FFF34F20();
    DAT_0000d616 = DAT_0000d616 | 0x40;
   }
  }
 }
 bVar2 = (DAT_0000e9e2 & 0x10) != 0;
 if (((DAT_0000e9e2 & 0x20) == 0) && ((DAT_0000e9e4 & 0x20) != 0)) {
  if (!bVar2) {
   DAT_0000e9e2 = DAT_0000e9e2 | 0x10;
   return;
  }
 }
 else if (bVar2) {
  DAT_0000e9e2 = DAT_0000e9e2 & 0xef;
 }
 return;
}

/* @@ 0xFFF444B6 sub_FFF444B6 | 138B | ghidra | callers(1): sub_FFF44368 | strings:          */
void sub_FFF444B6(void)
{
 int iVar1;
 byte local_4 [4];
 if (DAT_0000c32c != '\0') {
  local_4[0] = local_4[0] & 0x1f;
  iVar1 = sub_FFF7B5FB(&DAT_0000e9f4,"        ",8);
  if (iVar1 != 0) {
   iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_0000ea10,8);
   if ((iVar1 == 0) && (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,"        ",8), iVar1 != 0)) {
    local_4[0] = local_4[0] | 0x20;
   }
   if ((DAT_0000e9e4 & 7) == 1) {
    local_4[0] = local_4[0] & 0x3f | 0x40;
   }
   else if ((DAT_0000e9e4 & 7) == 2) {
    local_4[0] = local_4[0] & 0x3f | 0x80;
   }
  }
  sub_FFF11A7B(5,local_4);
 }
 return;
}

/* @@ 0xFFF44540 sub_FFF44540 | 9B | ghidra | callers(1): sub_FFF4EAF2 */
void sub_FFF44540(void)
{
 DAT_0000db83 = DAT_0000db83 | 8;
 return;
}

/* @@ 0xFFF44549 sub_FFF44549 | 14B | ghidra | callers(0):  */
bool sub_FFF44549(void)
{
 return (DAT_0000db83 & 8) != 0;
}

/* @@ 0xFFF44557 sub_FFF44557 | 12B | ghidra | callers(0):  */
void sub_FFF44557(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000db84 = DAT_0000db84 & 0x7f;
 }
 else {
  DAT_0000db84 = DAT_0000db84 | 0x80;
 }
 return;
}

/* @@ 0xFFF44563 sub_FFF44563 | 57B | ghidra | callers(0):  */
void sub_FFF44563(void)
{
 byte bVar1;
 if ((DAT_0000db7e & 4) == 0) {
  bVar1 = DAT_0000e9e2 & 0x40;
 }
 else {
  bVar1 = DAT_0000db84 & 0x80;
 }
 if (bVar1 != 0) {
  DAT_00003fcc = 500;
 }
 if (DAT_0000db85 == '\0') {
  DAT_0000db85 = '\x01';
 }
 return;
}

/* @@ 0xFFF4459C sub_FFF4459C | 10B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF4459C(void)
{
 DAT_0000db85 = 0;
 return;
}

/* @@ 0xFFF445A6 sub_FFF445A6 | 9B | ghidra | callers(1): sub_FFF46310 */
undefined1 sub_FFF445A6(void)
{
 return DAT_0000db85;
}

/* @@ 0xFFF445AF sub_FFF445AF | 26B | ghidra | callers(1): sub_FFF44643 */
undefined4 sub_FFF445AF(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000db7f & 0x80) != 0) && (DAT_00003fcc == 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF445C9 sub_FFF445C9 | 9B | ghidra | callers(6): sub_FFF35D9B, sub_FFF3CD11, sub_FFF4463C, sub_FFF44643, sub_FFF4DD8B */
void sub_FFF445C9(void)
{
 DAT_0000db7f = DAT_0000db7f & 0x7f;
 return;
}

/* @@ 0xFFF445D2 sub_FFF445D2 | 12B | ghidra | callers(3): sub_FFF4463C, sub_FFF44643, sub_FFF44688 */
void sub_FFF445D2(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000db7f = DAT_0000db7f & 0xbf;
 }
 else {
  DAT_0000db7f = DAT_0000db7f | 0x40;
 }
 return;
}

/* @@ 0xFFF445DE sub_FFF445DE | 14B | ghidra | callers(14): sub_FFF11C5D, sub_FFF1268F, sub_FFF18461, sub_FFF18D60, sub_FFF4184B */
bool sub_FFF445DE(void)
{
 return (DAT_0000db7f & 0x40) != 0;
}

/* @@ 0xFFF445EC sub_FFF445EC | 12B | ghidra | callers(3): sub_FFF44643, sub_FFF44688, sub_FFF53559 */
void sub_FFF445EC(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000db7f = DAT_0000db7f & 0xdf;
 }
 else {
  DAT_0000db7f = DAT_0000db7f | 0x20;
 }
 return;
}

/* @@ 0xFFF445F8 sub_FFF445F8 | 14B | ghidra | callers(1): sub_FFF5842A */
bool sub_FFF445F8(void)
{
 return (DAT_0000db7f & 0x20) != 0;
}

/* @@ 0xFFF44606 sub_FFF44606 | 11B | ghidra | callers(1): sub_FFF11C5D */
void sub_FFF44606(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000db9e;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF44611 sub_FFF44611 | 43B | ghidra | callers(1): sub_FFF5842A */
void sub_FFF44611(undefined1 *param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_0000db9e;
 puVar1 = param_1;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = param_1 + 8;
 puVar2 = &DAT_0000dbae;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = param_1 + 0x10;
 puVar2 = &DAT_0000dba6;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF4463C sub_FFF4463C | 7B | ghidra | callers(2): sub_FFF44643, sub_FFF4E93D */
void sub_FFF4463C(void)
{
 sub_FFF445D2(0);
 sub_FFF445C9();
 return;
}

/* @@ 0xFFF44643 sub_FFF44643 | 69B | ghidra | callers(1): sub_FFF41339 */
void sub_FFF44643(void)
{
 int iVar1;
 bool bVar2;
 iVar1 = sub_FFF445AF();
 if (iVar1 != 0) {
  bVar2 = sub_FFF0E6D2();
  if (bVar2) {
   sub_FFF4463C();
   return;
  }
  DAT_0000dbbe = 1;
  sub_FFF445D2(1);
  sub_FFF445EC(1);
  sub_FFF445C9();
  sub_FFF688F6();
  if (DAT_0000c33c == '\x02') {
   DAT_0000e9ca = 0;
   sub_FFF686FE();
   return;
  }
 }
 return;
}

/* @@ 0xFFF44688 sub_FFF44688 | 133B | ghidra | callers(1): sub_FFF4184B */
void sub_FFF44688(void)
{
 bool bVar1;
 char cVar2;
 if (DAT_0000c33c == '\x01') {
  bVar1 = sub_FFF45471();
  if (!bVar1) {
   return;
  }
  goto LAB_fff446f0;
 }
 if (DAT_0000c33c != '\x02') {
  DAT_0000dbbe = 0;
  sub_FFF445D2(0);
  sub_FFF445EC(0);
  return;
 }
 cVar2 = sub_FFF6872F();
 if (DAT_0000dbbe != '\0') {
  if (cVar2 == '\x02') {
   if (DAT_0000e9ca < 0x19) goto LAB_fff446ce;
   sub_FFF6871C();
  }
  DAT_0000dbbe = '\0';
 }
LAB_fff446ce:
 bVar1 = sub_FFF45471();
 if ((((!bVar1) || (DAT_0000dbbe != '\0')) || (cVar2 = sub_FFF6872F(), cVar2 == '\x01')) ||
  (DAT_00001ab8 == '\x01')) {
  return;
 }
LAB_fff446f0:
 sub_FFF445D2(0);
 return;
}

/* @@ 0xFFF4470D sub_FFF4470D | 68B | ghidra | callers(1): sub_FFF46A7B | strings:          */
undefined4 sub_FFF4470D(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_0000e9e4 & 7) == 6) && (iVar1 = sub_FFF7B5FB(&DAT_0000e9f4,"        ",8), iVar1 != 0))
  && (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_0000ea10,8), iVar1 == 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF44751 sub_FFF44751 | 14B | ghidra | callers(3): sub_FFF11D3E, sub_FFF11F21, sub_FFF6ED05 */
bool sub_FFF44751(void)
{
 return DAT_0000dbbf == '\0';
}

/* @@ 0xFFF4475F sub_FFF4475F | 38B | ghidra | callers(6): sub_FFF442C2, sub_FFF44785, sub_FFF44799, sub_FFF44847, sub_FFF448A2 */
char sub_FFF4475F(void)
{
 if ((DAT_0000dbbf == '\x02') && (DAT_0000e9da == '\0')) {
  DAT_0000dbbf = '\0';
  sub_FFF448AD();
 }
 return DAT_0000dbbf;
}

/* @@ 0xFFF44785 sub_FFF44785 | 20B | ghidra | callers(2): sub_FFF43F29, sub_FFF448A2 */
undefined4 sub_FFF44785(void)
{
 char cVar2;
 undefined4 uVar1;
 cVar2 = sub_FFF4475F();
 if (cVar2 == '\0') {
  return 0;
 }
 DAT_0000dbbf = 0;
 uVar1 = sub_FFF448AD();
 return uVar1;
}

/* @@ 0xFFF44799 sub_FFF44799 | 174B | ghidra | callers(2): sub_FFF36D8F, sub_FFF43730 */
void sub_FFF44799(void)
{
 char cVar2;
 bool bVar3;
 undefined1 *puVar1;
 undefined1 *puVar4;
 int iVar5;
 cVar2 = sub_FFF4475F();
 if (cVar2 != '\0') {
  DAT_0000dbbf = 1;
  return;
 }
 if ((DAT_0000e9e2 & 0x40) != 0) {
  DAT_0000dbc0 = (DAT_0000e9e2 & 0x20) != 0;
  DAT_0000dbc1 = (DAT_0000e9e2 & 0x10) != 0;
  if ((DAT_0000e9e3 & 1) == 0) {
   DAT_0000dbc2 = DAT_0000dbc2 & 0x7f;
  }
  else {
   DAT_0000dbc2 = DAT_0000dbc2 | 0x80;
  }
  DAT_0000dbc2 = DAT_0000dbc2 | 0x40;
  bVar3 = sub_FFF45457();
  if (bVar3) {
   DAT_0000dbc2 = DAT_0000dbc2 | 0x20;
  }
  else {
   DAT_0000dbc2 = DAT_0000dbc2 & 0xdf;
  }
  puVar1 = &DAT_0000dbc3;
  puVar4 = &DAT_0000dbb6;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar4;
   puVar1 = puVar1 + 1;
   puVar4 = puVar4 + 1;
  }
  DAT_0000dbcb = sub_FFF45506();
  DAT_0000dbbf = 1;
 }
 if ((DAT_0000e9e3 & 4) == 0) {
  DAT_0000dbcc = DAT_0000dbcc & 0xbf;
 }
 else {
  DAT_0000dbcc = DAT_0000dbcc | 0x40;
 }
 if ((DAT_0000e9e3 & 2) == 0) {
  DAT_0000dbcc = DAT_0000dbcc & 0x7f;
 }
 else {
  DAT_0000dbcc = DAT_0000dbcc | 0x80;
 }
 DAT_00003770 = DAT_00003fca;
 return;
}

/* @@ 0xFFF44847 sub_FFF44847 | 101B | ghidra | callers(2): sub_FFF36D5D, sub_FFF43768 */
void sub_FFF44847(void)
{
 char cVar1;
 cVar1 = sub_FFF4475F();
 if (cVar1 == '\x01') {
  DAT_0000dbbf = 2;
  DAT_0000e9da = 0xfa;
  return;
 }
 if ((DAT_0000dbcc & 0x40) == 0) {
  DAT_0000e9e3 = DAT_0000e9e3 & 0xfb;
 }
 else {
  DAT_0000e9e3 = DAT_0000e9e3 | 4;
 }
 if ((DAT_0000dbcc & 0x80) == 0) {
  DAT_0000e9e3 = DAT_0000e9e3 & 0xfd;
 }
 else {
  DAT_0000e9e3 = DAT_0000e9e3 | 2;
 }
 DAT_00003fca = DAT_00003770;
 if (((DAT_0000d5f2 & 0xf) == 8) && ((DAT_0000e9e2 & 0x80) != 0)) {
  return;
 }
 sub_FFF35F16();
 return;
}

/* @@ 0xFFF448A2 sub_FFF448A2 | 11B | ghidra | callers(2): sub_FFF3698E, sub_FFF4394F */
undefined4 sub_FFF448A2(void)
{
 char cVar2;
 undefined4 uVar1;
 cVar2 = sub_FFF4475F();
 if (cVar2 == '\x01') {
  uVar1 = sub_FFF44785();
  return uVar1;
 }
 uVar1 = sub_FFF448F9();
 return uVar1;
}

/* @@ 0xFFF448AD sub_FFF448AD | 76B | ghidra | callers(2): sub_FFF4475F, sub_FFF44785 */
undefined1 * sub_FFF448AD(void)
{
 undefined1 *puVar1;
 int iVar2;
 if ((DAT_0000dbc0 != '\0') || (DAT_0000dbc1 != '\0')) {
  DAT_0000dbc0 = '\0';
  DAT_0000dbc1 = '\0';
  sub_FFF4DE08();
 }
 puVar1 = &DAT_0000dbc3;
 DAT_0000dbc2 = DAT_0000dbc2 & 0x1f;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dbcb = 0xff;
 return puVar1;
}

/* @@ 0xFFF448F9 sub_FFF448F9 | 21B | ghidra | callers(1): sub_FFF448A2 */
undefined4 sub_FFF448F9(void)
{
 undefined4 in_R1;
 DAT_0000dbcc = DAT_0000dbcc & 0x3f;
 DAT_00003770 = 0x2ee;
 return in_R1;
}

