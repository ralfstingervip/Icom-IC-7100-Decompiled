/* @@ 0xFFF460BA sub_FFF460BA | 110B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF460BA(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000dcb7 = 0;
 sub_FFF4612F();
 sub_FFF46148();
 DAT_0000dcba = DAT_0000dcba & 0xbf;
 DAT_0000dcbb = 0;
 puVar1 = &DAT_0000dcbc;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dcd0;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dce4 = 0;
 DAT_0000dce5 = 0;
 puVar1 = &DAT_0000dce6;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dcfa;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF46128 sub_FFF46128 | 7B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF46128(void)
{
 sub_FFF46306();
 sub_FFF466A9();
 return;
}

/* @@ 0xFFF4612F sub_FFF4612F | 25B | ghidra | callers(1): sub_FFF460BA */
void sub_FFF4612F(void)
{
 DAT_0000dcb8 = DAT_0000dcb8 & 0xbf;
 DAT_0000dcb9 = DAT_0000dcb9 & 0xbf;
 DAT_0000dcba = DAT_0000dcba & 0x7f;
 return;
}

/* @@ 0xFFF46148 sub_FFF46148 | 17B | ghidra | callers(2): sub_FFF460BA, sub_FFF466A9 */
void sub_FFF46148(void)
{
 DAT_0000dcb8 = DAT_0000dcb8 & 0x7f;
 DAT_0000dcb9 = DAT_0000dcb9 & 0x7f;
 return;
}

/* @@ 0xFFF46159 sub_FFF46159 | 219B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF46159(void)
{
 bool bVar1;
 if (DAT_0000c34a == '\x01') {
  sub_FFF47001();
 }
 sub_FFF486BB();
 if (DAT_0000c348 == '\0') {
  sub_FFF46310();
 }
 else {
  sub_FFF46306();
  bVar1 = sub_FFF54E36();
  if (bVar1) {
   sub_FFF4AC5D();
  }
  sub_FFF47120();
 }
 sub_FFF4957B();
 sub_FFF497E4();
 sub_FFF487F3();
 sub_FFF498AF();
 sub_FFF46298();
 sub_FFF463A8();
 sub_FFF464CF();
 return;
}

/* @@ 0xFFF461A7 sub_FFF461A7 | 106B | ghidra | callers(2): sub_FFF46310, sub_FFF470BC */
void sub_FFF461A7(int param_1,byte *param_2,byte *param_3)
{
 byte bVar1;
 char cVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 if ((DAT_0000dcb8 & 0x80) == 0) {
  puVar3 = &DAT_0000dcfa;
  uVar6 = 0;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0x66;
   puVar3 = puVar3 + 1;
  }
  uVar5 = (uint)*param_3;
  do {
   (&DAT_0000dcfb)[uVar6] = *(undefined1 *)(uVar5 + param_1);
   bVar1 = *param_3;
   uVar7 = uVar6 + 1;
   *param_3 = bVar1 + 1;
   if (199 < (byte)(bVar1 + 1)) {
    *param_3 = 0;
   }
   uVar6 = uVar7 & 0xff;
  } while ((uVar6 < 5) && (uVar5 = (uint)*param_3, uVar5 != *param_2));
  cVar2 = (char)uVar7;
  if ((DAT_0000e9e0 & 8) == 0) {
   DAT_0000dcfa = cVar2 + '0';
  }
  else {
   DAT_0000dcfa = cVar2 + ' ';
  }
  DAT_0000dcb8 = DAT_0000dcb8 | 0x80;
 }
 return;
}

/* @@ 0xFFF46211 sub_FFF46211 | 108B | ghidra | callers(1): sub_FFF470BC */
void sub_FFF46211(int param_1,ushort *param_2,ushort *param_3)
{
 ushort uVar1;
 char cVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 if ((DAT_0000dcb8 & 0x80) == 0) {
  puVar3 = &DAT_0000dcfa;
  uVar6 = 0;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0x66;
   puVar3 = puVar3 + 1;
  }
  uVar5 = (uint)*param_3;
  do {
   (&DAT_0000dcfb)[uVar6] = *(undefined1 *)(uVar5 + param_1);
   uVar1 = *param_3;
   uVar7 = uVar6 + 1;
   *param_3 = uVar1 + 1;
   if (0x14c < (ushort)(uVar1 + 1)) {
    *param_3 = 0;
   }
   uVar6 = uVar7 & 0xff;
  } while ((uVar6 < 5) && (uVar5 = (uint)*param_3, uVar5 != *param_2));
  cVar2 = (char)uVar7;
  if ((DAT_0000e9e0 & 8) == 0) {
   DAT_0000dcfa = cVar2 + '0';
  }
  else {
   DAT_0000dcfa = cVar2 + ' ';
  }
  DAT_0000dcb8 = DAT_0000dcb8 | 0x80;
 }
 return;
}

/* @@ 0xFFF4627D sub_FFF4627D | 27B | ghidra | callers(1): sub_FFF505CB */
bool sub_FFF4627D(void)
{
 bool bVar1;
 bVar1 = sub_FFF4DF0E(&DAT_0000dcd0,(uint)DAT_0000c797);
 DAT_0000dcba = DAT_0000dcba | 0x80;
 return bVar1;
}

/* @@ 0xFFF46298 sub_FFF46298 | 83B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF46298(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dcba & 0x80) != 0;
 if ((bVar1) && ((DAT_0000dcb8 & 0x40) == 0)) {
  DAT_0000dcba = DAT_0000dcba & 0x7f;
  sub_FFF462EB();
  bVar1 = (DAT_0000dcba & 0x80) != 0;
  DAT_0000dcb8 = DAT_0000dcb8 | 0x40;
 }
 if ((bVar1) || ((DAT_0000dcb8 & 0x40) != 0)) {
  DAT_0000dcb9 = DAT_0000dcb9 | 0x40;
  return;
 }
 DAT_0000dcb9 = DAT_0000dcb9 & 0xbf;
 return;
}

/* @@ 0xFFF462EB sub_FFF462EB | 27B | ghidra | callers(1): sub_FFF46298 */
void sub_FFF462EB(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 DAT_0000dce4 = 0;
 puVar1 = &DAT_0000dcbc;
 puVar2 = &DAT_0000dcd0;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF46306 sub_FFF46306 | 10B | ghidra | callers(4): sub_FFF46128, sub_FFF46159, sub_FFF46310, sub_FFF50063 */
void sub_FFF46306(void)
{
 DAT_0000e7d0._1_1_ = DAT_0000e7d0._0_1_;
 return;
}

/* @@ 0xFFF46310 sub_FFF46310 | 133B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF46310(void)
{
 bool bVar3;
 int iVar1;
 char cVar4;
 uint uVar2;
 if (DAT_0000e7d0._0_1_ == (char)DAT_0000e7d0) {
  bVar3 = sub_FFF464B5();
  if (!bVar3) {
   return;
  }
  bVar3 = sub_FFF46499();
  if (bVar3) {
   return;
  }
  sub_FFF464C3(0);
  return;
 }
 iVar1 = sub_FFF4DCB9();
 if ((iVar1 == 0) && (iVar1 = sub_FFF36DD6(), iVar1 == 0)) {
  sub_FFF46306();
  return;
 }
 if (DAT_0000c33d == '\0') {
  uVar2 = 0;
 }
 else {
  if ((DAT_0000e9e1 & 0x80) != 0) goto LAB_fff46372;
  if (DAT_00003fcc != 0) {
   return;
  }
  cVar4 = sub_FFF445A6();
  if (cVar4 == '\0') {
   return;
  }
  uVar2 = 1;
 }
 sub_FFF464C3(uVar2);
LAB_fff46372:
 if ((DAT_0000db71 & 0x80) == 0) {
  return;
 }
 sub_FFF461A7(0xe708,(byte *)&DAT_0000e7d0,(byte *)((int)&DAT_0000e7d0 + 1));
 return;
}

/* @@ 0xFFF46395 sub_FFF46395 | 19B | ghidra | callers(1): sub_FFF44E47 */
void sub_FFF46395(void)
{
 DAT_0000dcb7 = 0;
 DAT_0000da49._0_1_ = 0;
 return;
}

/* @@ 0xFFF463A8 sub_FFF463A8 | 241B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF463A8(void)
{
 byte bVar1;
 int iVar2;
 bool bVar3;
 iVar2 = sub_FFF45D84();
 if (iVar2 == 0) {
  return;
 }
 bVar1 = DAT_0008c047;
 if ((bVar1 & 0x20) == 0) {
  if (DAT_0000dcb7 == '\0') {
   if (DAT_0000da49._0_1_ < 200) {
    return;
   }
   DAT_0000dcb7 = 1;
   return;
  }
 }
 else {
  DAT_0000dcb7 = '\0';
 }
 DAT_0000da49._0_1_ = 0;
 bVar3 = sub_FFF450DB();
 if (!bVar3) {
  if (DAT_0000da08._0_1_ < 2) {
   return;
  }
  bVar3 = (DAT_0000dcb8 & 0x40) != 0;
  if ((bVar3) && (((DAT_0000dcbb & 1) == 0 || ((DAT_0000dcb8 & 0x80) == 0)))) {
   sub_FFF4509D(DAT_0000dce4 + 0x40);
   sub_FFF450AE(&DAT_0000dcbc + (uint)DAT_0000dce4 * 5);
   DAT_0000dce4 = DAT_0000dce4 + 1;
   if (3 < DAT_0000dce4) {
    DAT_0000dcb8 = DAT_0000dcb8 & 0xbf;
   }
   DAT_0000dcbb = 1;
  }
  else {
   if ((DAT_0000dcb8 & 0x80) == 0) {
    return;
   }
   if (((DAT_0000dcbb & 1) == 0) && (bVar3)) {
    return;
   }
   sub_FFF4509D(DAT_0000dcfa);
   sub_FFF450AE(&DAT_0000dcfb);
   DAT_0000dcb8 = DAT_0000dcb8 & 0x7f;
   DAT_0000dcbb = 0;
  }
 }
 DAT_0000da08._0_1_ = 0;
 return;
}

/* @@ 0xFFF46499 sub_FFF46499 | 14B | ghidra | callers(2): sub_FFF46310, sub_FFF470BC */
bool sub_FFF46499(void)
{
 return (DAT_0000dcb8 & 0x80) != 0;
}

/* @@ 0xFFF464A7 sub_FFF464A7 | 14B | ghidra | callers(1): sub_FFF4DD34 */
bool sub_FFF464A7(void)
{
 return (DAT_0000dcb9 & 0x40) != 0;
}

/* @@ 0xFFF464B5 sub_FFF464B5 | 14B | ghidra | callers(3): sub_FFF46310, sub_FFF470BC, sub_FFF4DD34 */
bool sub_FFF464B5(void)
{
 return (DAT_0000dcb9 & 0x80) != 0;
}

/* @@ 0xFFF464C3 sub_FFF464C3 | 12B | ghidra | callers(5): sub_FFF46310, sub_FFF470BC, sub_FFF47422, sub_FFF47935, sub_FFF4E93D */
void sub_FFF464C3(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dcb9 = DAT_0000dcb9 & 0x7f;
 }
 else {
  DAT_0000dcb9 = DAT_0000dcb9 | 0x80;
 }
 return;
}

/* @@ 0xFFF464CF sub_FFF464CF | 141B | ghidra | callers(0):  */
void sub_FFF464CF(void)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 byte local_c;
 undefined1 auStack_b [7];
 if ((DAT_0000dbcd & 8) != 0) {
  DAT_0000dbcd = DAT_0000dbcd & 0xf7;
  sub_FFF45522(&local_c);
  iVar2 = (int)(uint)local_c >> 4;
  uVar3 = local_c & 0xf;
  if (iVar2 == 2) {
   if ((((DAT_0000e9e0 & 8) != 0) && ((local_c & 0xf) != 0)) &&
    ((uVar3 < 6 && (bVar1 = sub_FFF4F482(), !bVar1)))) {
    sub_FFF4F393(auStack_b,uVar3);
    return;
   }
  }
  else if (iVar2 == 3) {
   if ((((DAT_0000e9e0 & 8) == 0) && ((local_c & 0xf) != 0)) && (uVar3 < 6)) {
    bVar1 = sub_FFF4F482();
    if (!bVar1) {
     sub_FFF4F393(auStack_b,uVar3);
    }
    sub_FFF47A2A(auStack_b,uVar3);
    return;
   }
  }
  else if ((iVar2 == 4) && (uVar3 < 4)) {
   sub_FFF4655C((char *)&local_c);
  }
 }
 return;
}

/* @@ 0xFFF4655C sub_FFF4655C | 217B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF4655C(char *param_1)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 if (*param_1 == '@') {
  DAT_0000dcba = DAT_0000dcba | 0x40;
  DAT_0000dce5 = 'A';
  puVar2 = &DAT_0000dce6;
  for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  iVar1 = sub_FFF46635(param_1);
  if (iVar1 == 0) {
   return;
  }
 }
 else {
  if ((DAT_0000dcba & 0x40) == 0) {
   return;
  }
  if (*param_1 == DAT_0000dce5) {
   iVar1 = sub_FFF46635(param_1);
   if (iVar1 == 0) {
    if (*param_1 == 'C') {
     sub_FFF46690(&DAT_0000dce6,0x14);
     puVar2 = &DAT_0000ea56;
     puVar3 = &DAT_0000dce6;
     for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar2 = *puVar3;
      puVar2 = puVar2 + 1;
      puVar3 = puVar3 + 1;
     }
     puVar2 = &DAT_0000e9e8;
     puVar3 = &DAT_0000e9f4;
     for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar2 = *puVar3;
      puVar2 = puVar2 + 1;
      puVar3 = puVar3 + 1;
     }
     sub_FFF6DA77(&DAT_0000dce6);
     sub_FFF44327(0xe9f4);
     sub_FFF58328();
     sub_FFF4B6C2();
     sub_FFF11A7B(3,(byte *)0x0);
     sub_FFF46A5E(&DAT_0000ea56);
     DAT_0000dcba = DAT_0000dcba & 0xbf;
     DAT_0000e9e7 = DAT_0000e9e7 & 0xbf;
     sub_FFF06F55();
    }
   }
   else {
    DAT_0000dcba = DAT_0000dcba & 0xbf;
   }
   DAT_0000dce5 = DAT_0000dce5 + '\x01';
   return;
  }
 }
 DAT_0000dcba = DAT_0000dcba & 0xbf;
 return;
}

/* @@ 0xFFF46635 sub_FFF46635 | 91B | ghidra | callers(1): sub_FFF4655C */
undefined4 sub_FFF46635(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 cVar1 = *param_1;
 if (cVar1 == '@') {
  pcVar2 = &DAT_0000dce6;
  for (iVar3 = 5; param_1 = param_1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
  }
 }
 else if (cVar1 == 'A') {
  pcVar2 = &DAT_0000dceb;
  for (iVar3 = 5; param_1 = param_1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
  }
 }
 else if (cVar1 == 'B') {
  pcVar2 = &DAT_0000dcf0;
  for (iVar3 = 5; param_1 = param_1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
  }
 }
 else {
  if (cVar1 != 'C') {
   return 1;
  }
  pcVar2 = &DAT_0000dcf5;
  for (iVar3 = 5; param_1 = param_1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
  }
 }
 return 0;
}

/* @@ 0xFFF46690 sub_FFF46690 | 25B | ghidra | callers(2): sub_FFF4655C, sub_FFF48087 */
void sub_FFF46690(byte *param_1,uint param_2)
{
 int iVar1;
 for (iVar1 = 0; iVar1 < (int)(param_2 & 0xff); iVar1 = iVar1 + 1) {
  if (0xef < *param_1) {
   *param_1 = 0x5f;
  }
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF466A9 sub_FFF466A9 | 527B | ghidra | callers(2): sub_FFF46128, sub_FFF4EE0F | strings: GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          ; _____________________________000000 */
void sub_FFF466A9(void)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 uint uVar4;
 bool bVar5;
 undefined1 *local_10 [4];
 _DAT_000038d2 = 0;
 DAT_0000e1a3 = 0;
 DAT_0000e1a2 = 0;
 DAT_0000dd2c = 0;
 DAT_0000dd2e = 1;
 DAT_0000dd2f = 0;
 DAT_00003fce = 0;
 DAT_0000e9cd = 0;
 DAT_0000e9ce = 0;
 DAT_0000e9cf = 0;
 DAT_0000e9d0 = 0;
 DAT_0000e9d1 = 0;
 DAT_0000dd30 = 0;
 DAT_0000dd31 = 0;
 DAT_0000dd32 = 0;
 DAT_0000dd33 = 0;
 DAT_0000dd34 = 0;
 DAT_0000dd35 = 0;
 DAT_0000dd37 = 0;
 DAT_0000dd38 = 0;
 DAT_0000dd39 = 0;
 DAT_0000dd3a = 0;
 DAT_0000dd3b = 0;
 DAT_0000dd3c = 0;
 DAT_0000dd3e = 0;
 DAT_0000dd3f = 0;
 DAT_0000dd40 = 0;
 DAT_0000dd41 = 0;
 DAT_0000dd42 = 0;
 DAT_0000dd43 = 0;
 DAT_0000e20c = 0;
 DAT_0000e20b = 0;
 DAT_0000e20d = 0;
 local_10[0] = &DAT_fff9cc91;
 local_10[1] = &DAT_fff9cc91;
 local_10[2] = &DAT_fff9cc91;
 local_10[3] = &DAT_fff9cc91;
 bVar5 = (DAT_0000dd00 & 4) != 0;
 if (bVar5) {
  local_10[0] = &aGllGgaRmcGsaVt;
 }
 uVar4 = (uint)bVar5;
 if ((DAT_0000dd00 & 8) != 0) {
  local_10[uVar4] = &DAT_fff9ccdb;
  uVar4 = uVar4 + 1;
 }
 if ((DAT_0000dd00 & 0x10) != 0) {
  local_10[uVar4] = &DAT_fff9ccdf;
  uVar4 = uVar4 + 1;
 }
 if ((DAT_0000dd00 & 2) != 0) {
  local_10[uVar4] = &DAT_fff9cce3;
  uVar4 = uVar4 + 1;
 }
 if ((uVar4 < 4) && ((DAT_0000dd00 & 1) != 0)) {
  local_10[uVar4] = &DAT_fff9cce7;
  uVar4 = uVar4 + 1;
 }
 if ((uVar4 < 4) && ((DAT_0000dd00 & 0x20) != 0)) {
  DAT_0000e20b = 1;
 }
 DAT_00000c78 = local_10[0];
 DAT_00000c7c = local_10[1];
 DAT_00000c80 = local_10[2];
 DAT_00000c84 = local_10[3];
 sub_FFF46BE0(&DAT_0000e21b);
 DAT_0000e438 = 0;
 DAT_0000e439 = 0;
 DAT_000039c2 = 0;
 DAT_000039c4 = 0;
 DAT_000039c6 = 0;
 pcVar2 = "_____________________________000000";
 pcVar1 = &DAT_00000bfc;
 for (iVar3 = 0x2c; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 DAT_0000e1a4 = 0;
 sub_FFF4A252();
 if (DAT_0000c348 == '\0') {
  return;
 }
 sub_FFF46148();
 return;
}

/* @@ 0xFFF468B8 sub_FFF468B8 | 146B | ghidra | callers(2): sub_FFF44368, sub_FFF4DC4D */
void sub_FFF468B8(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dd14;
 for (iVar2 = 0x13; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b48;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b51;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b5a;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b70;
 for (iVar2 = 0x2b; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b64;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b66;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000b68 = 0xffffffff;
 DAT_00000b6c = 0x7fffffff;
 puVar1 = &DAT_00000b9b;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000ca4 = 0;
 sub_FFF469CF();
 DAT_00000cb4 = 0;
 sub_FFF4A5D5();
 return;
}

/* @@ 0xFFF4694A sub_FFF4694A | 133B | ghidra | callers(2): sub_FFF47B13, sub_FFF4DC4D */
void sub_FFF4694A(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000ba1;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000baa;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000bb3;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000bcc;
 for (iVar2 = 0x2b; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000bbd;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000bbf;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000bc2 = 0xffff;
 DAT_00000bc4 = 0xffff;
 DAT_00000bc8 = 0x7fffffff;
 puVar1 = &DAT_00000bf7;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000ba0 = 0;
 DAT_0000e6d4 = 0;
 return;
}

/* @@ 0xFFF469CF sub_FFF469CF | 49B | ghidra | callers(2): sub_FFF468B8, sub_FFF4A55E */
void sub_FFF469CF(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00000ca5 = 0;
 puVar1 = &DAT_00000ca6;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000caa;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000cb0 = 0x7fffffff;
 return;
}

/* @@ 0xFFF46A00 sub_FFF46A00 | 94B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF46A00(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000c28;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000c31;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000c3b;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000c40 = 0x7fffffff;
 puVar1 = &DAT_00000c44;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000c50;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000c64;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF46A5E sub_FFF46A5E | 14B | ghidra | callers(1): sub_FFF4655C */
void sub_FFF46A5E(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000c64;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF46A6C sub_FFF46A6C | 15B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF46A6C(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000c64;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF46A7B sub_FFF46A7B | 357B | ghidra | callers(2): sub_FFF47B13, sub_FFF499A6 */
void sub_FFF46A7B(void)
{
 undefined1 *puVar1;
 char cVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 puVar1 = &DAT_00000baa;
 puVar3 = &DAT_00000b51;
 for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar1 = &DAT_00000bb3;
 puVar3 = &DAT_00000b5a;
 for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 _DAT_00000bbd = _DAT_00000b64;
 _DAT_00000bbf = _DAT_00000b66;
 DAT_00000bc2 = DAT_00000b68._0_2_;
 DAT_00000bc4 = DAT_00000b68._2_2_;
 DAT_00000bc8 = DAT_00000b6c;
 _DAT_00000bf7 = _DAT_00000b9b;
 puVar1 = &DAT_00000ba1;
 puVar3 = &DAT_00000b48;
 for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar1 = &DAT_00000bcc;
 puVar3 = &DAT_00000b70;
 for (iVar4 = 0x2b; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 iVar4 = sub_FFF4470D();
 if (((iVar4 != 0) && (iVar4 = sub_FFF7B5FB(&DAT_00000b51,"          ",9), iVar4 != 0)) &&
  (iVar4 = sub_FFF7B5FB(&DAT_00000b5a,"          ",10), iVar4 != 0)) {
  iVar4 = sub_FFF7B5FB(&DAT_00000c44,&DAT_0000e9f4,0xc);
  puVar1 = &DAT_00000c28;
  puVar3 = &DAT_00000b51;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar1 = &DAT_00000c31;
  puVar3 = &DAT_00000b5a;
  for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  _DAT_00000c3b = _DAT_00000b9b;
  DAT_00000c40 = DAT_00000b6c;
  puVar1 = &DAT_00000c44;
  puVar3 = &DAT_0000e9f4;
  for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar1 = &DAT_00000c50;
  puVar3 = &DAT_00000c64;
  for (iVar5 = 0x14; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  iVar5 = sub_FFF19861();
  if ((iVar5 == 0) && (DAT_0000c32e != '\0')) {
   cVar2 = sub_FFF10EC0();
   if ((cVar2 == ']') && (iVar4 == 0)) {
    sub_FFF118E9();
   }
   else {
    sub_FFF10FAE(0x5d,'\0',sub_FFF118F2);
   }
  }
 }
 DAT_00000ba0 = 1;
 sub_FFF4A59D(0xb48);
 sub_FFF4A63D(0xb48);
 return;
}

/* @@ 0xFFF46BE0 sub_FFF46BE0 | 58B | ghidra | callers(2): sub_FFF466A9, sub_FFF47120 */
void sub_FFF46BE0(undefined1 *param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 DAT_0000dd36 = 0x1f;
 DAT_0000dd3d = 0;
 puVar2 = &DAT_0000db72;
 puVar1 = param_1;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 param_1[8] = 0x2c;
 puVar1 = param_1 + 9;
 puVar2 = &DAT_0000c35b;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 param_1[0x1d] = 0xd;
 param_1[0x1e] = 10;
 return;
}

/* @@ 0xFFF46C1A sub_FFF46C1A | 391B | ghidra | callers(2): sub_FFF47001, sub_FFF4AC5D */
void sub_FFF46C1A(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 uint uVar3;
 if (((DAT_0000e1a3 & 2) != 0) && ((DAT_000038d2 & 2) == 0)) {
  DAT_0000dd30 = DAT_0000dd3e;
  DAT_0000dd37 = 0;
  puVar1 = &DAT_0000ddf0;
  puVar2 = &DAT_0000dd9a;
  for (uVar3 = (uint)DAT_0000dd3e; uVar3 != 0; uVar3 = uVar3 - 1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000e9ce = 0x78;
  DAT_0000e1a2 = DAT_0000e1a2 | 0x10;
  DAT_0000e1a3 = DAT_0000e1a3 & 0xfd;
 }
 if (((DAT_0000e1a3 & 4) != 0) && ((DAT_000038d2 & 4) == 0)) {
  DAT_0000dd31 = DAT_0000dd3f;
  DAT_0000dd38 = 0;
  puVar1 = &DAT_0000de9c;
  puVar2 = &DAT_0000de46;
  for (uVar3 = (uint)DAT_0000dd3f; uVar3 != 0; uVar3 = uVar3 - 1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000e9cf = 0x78;
  DAT_0000e1a2 = DAT_0000e1a2 | 0x20;
  DAT_0000e1a3 = DAT_0000e1a3 & 0xfb;
 }
 if (((DAT_0000e1a3 & 8) != 0) && ((DAT_000038d2 & 8) == 0)) {
  DAT_0000dd32 = DAT_0000dd40;
  DAT_0000dd39 = 0;
  puVar1 = &DAT_0000df48;
  puVar2 = &DAT_0000def2;
  for (uVar3 = (uint)DAT_0000dd40; uVar3 != 0; uVar3 = uVar3 - 1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000e9d0 = 0x78;
  DAT_0000e1a2 = DAT_0000e1a2 | 0x40;
  DAT_0000e1a3 = DAT_0000e1a3 & 0xf7;
 }
 if (((DAT_0000e1a3 & 0x10) != 0) && ((DAT_000038d2 & 0x10) == 0)) {
  DAT_0000dd33 = DAT_0000dd41;
  DAT_0000dd3a = 0;
  puVar1 = &DAT_0000dff4;
  puVar2 = &DAT_0000df9e;
  for (uVar3 = (uint)DAT_0000dd41; uVar3 != 0; uVar3 = uVar3 - 1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  if (DAT_0000e20b != '\0') {
   DAT_0000dd34 = DAT_0000dd42;
   DAT_0000dd3b = 0;
   puVar1 = &DAT_0000e0a0;
   puVar2 = &DAT_0000e04a;
   for (uVar3 = (uint)DAT_0000dd42; uVar3 != 0; uVar3 = uVar3 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   DAT_0000dd35 = DAT_0000dd43;
   DAT_0000dd3c = 0;
   puVar1 = &DAT_0000e14c;
   puVar2 = &DAT_0000e0f6;
   for (uVar3 = (uint)DAT_0000dd43; uVar3 != 0; uVar3 = uVar3 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
  }
  DAT_0000e9d1 = 0x78;
  DAT_0000e1a2 = DAT_0000e1a2 | 0x80;
  DAT_0000e1a3 = DAT_0000e1a3 & 0xef;
 }
 return;
}

/* @@ 0xFFF46DA1 sub_FFF46DA1 | 1355B | ghidra | callers(1): sub_FFF47001 | strings: GLL,GGA,RMC,GSA,VTG,ZDA,GSV,           */
void sub_FFF46DA1(void)
{
 bool bVar3;
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar4;
 uint uVar5;
 byte bVar6;
 byte bVar7;
 bVar3 = sub_FFF54E36();
 if (bVar3) goto LAB_fff46fee;
 if ((DAT_0000e20b == '\0') || (iVar1 = sub_FFF7B5FB(&DAT_0000dd47,"GSV,          ",3), iVar1 != 0)
  ) {
  iVar1 = sub_FFF7B5FB(&DAT_0000dd47,DAT_00000c78,3);
  if (iVar1 == 0) {
   puVar2 = &DAT_0000dd9a;
   puVar4 = &DAT_0000dd44;
   for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
    *puVar2 = *puVar4;
    puVar2 = puVar2 + 1;
    puVar4 = puVar4 + 1;
   }
   DAT_0000dd3e = DAT_0000dd2d;
   DAT_0000e1a3 = DAT_0000e1a3 | 2;
  }
  else {
   iVar1 = sub_FFF7B5FB(&DAT_0000dd47,DAT_00000c7c,3);
   if (iVar1 == 0) {
    puVar2 = &DAT_0000de46;
    puVar4 = &DAT_0000dd44;
    for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
     *puVar2 = *puVar4;
     puVar2 = puVar2 + 1;
     puVar4 = puVar4 + 1;
    }
    DAT_0000dd3f = DAT_0000dd2d;
    DAT_0000e1a3 = DAT_0000e1a3 | 4;
   }
   else {
    iVar1 = sub_FFF7B5FB(&DAT_0000dd47,DAT_00000c80,3);
    if (iVar1 == 0) {
     puVar2 = &DAT_0000def2;
     puVar4 = &DAT_0000dd44;
     for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
     DAT_0000dd40 = DAT_0000dd2d;
     DAT_0000e1a3 = DAT_0000e1a3 | 8;
    }
    else if ((DAT_0000e20b == '\0') &&
        (iVar1 = sub_FFF7B5FB(&DAT_0000dd47,DAT_00000c84,3), iVar1 == 0)) {
     puVar2 = &DAT_0000df9e;
     puVar4 = &DAT_0000dd44;
     for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
     DAT_0000dd41 = DAT_0000dd2d;
     DAT_0000e1a3 = DAT_0000e1a3 | 0x10;
    }
   }
  }
 }
 else {
  bVar7 = DAT_0000dd4b - 0x30;
  bVar6 = DAT_0000dd4d - 0x30;
  if (bVar6 < 4) {
   if (DAT_0000e20d == '\0') {
    if (bVar6 == 1) {
     puVar4 = &DAT_0000dd44;
     DAT_0000dd42 = 0;
     DAT_0000dd43 = 0;
     puVar2 = &DAT_0000df9e;
     DAT_0000e20c = bVar7;
     for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
     DAT_0000dd41 = DAT_0000dd2d;
     if (bVar7 == 1) goto LAB_fff46ee4;
     DAT_0000e20d = '\x01';
    }
   }
   else if (DAT_0000e20d == '\x01') {
    if (bVar6 == 1) {
     DAT_0000dd42 = 0;
     DAT_0000dd41 = 0;
     DAT_0000dd43 = 0;
     DAT_0000e20c = bVar7;
    }
    if (bVar7 == DAT_0000e20c) {
     if (bVar6 == 1) {
      puVar4 = &DAT_0000dd44;
      puVar2 = &DAT_0000df9e;
      for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
       *puVar2 = *puVar4;
       puVar2 = puVar2 + 1;
       puVar4 = puVar4 + 1;
      }
      DAT_0000dd41 = DAT_0000dd2d;
     }
     else if (bVar6 == 2) {
      puVar4 = &DAT_0000dd44;
      puVar2 = &DAT_0000e04a;
      for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
       *puVar2 = *puVar4;
       puVar2 = puVar2 + 1;
       puVar4 = puVar4 + 1;
      }
      DAT_0000dd42 = DAT_0000dd2d;
     }
     else if (bVar6 == 3) {
      puVar4 = &DAT_0000dd44;
      puVar2 = &DAT_0000e0f6;
      for (uVar5 = (uint)DAT_0000dd2d; uVar5 != 0; uVar5 = uVar5 - 1) {
       *puVar2 = *puVar4;
       puVar2 = puVar2 + 1;
       puVar4 = puVar4 + 1;
      }
      DAT_0000dd43 = DAT_0000dd2d;
     }
     if (bVar6 != bVar7) goto LAB_fff46fe6;
    }
LAB_fff46ee4:
    DAT_0000e1a3 = DAT_0000e1a3 | 0x10;
    DAT_0000e20d = '\0';
   }
  }
  else if (DAT_0000e20d == '\x01') goto LAB_fff46ee4;
 }
LAB_fff46fe6:
 DAT_0000e439 = DAT_0000e439 | 0x80;
LAB_fff46fee:
 sub_FFF490EB(&DAT_0000dd44,DAT_0000dd2d);
 return;
}

/* @@ 0xFFF47001 sub_FFF47001 | 165B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF47001(void)
{
 char cVar1;
 byte bVar2;
LAB_fff47015:
 while( true ) {
  if ((uint)DAT_0000e89b == (uint)DAT_0000e89a) {
   return;
  }
  cVar1 = (&DAT_0000e7d2)[DAT_0000e89b];
  DAT_0000e89b = DAT_0000e89b + 1;
  if (199 < DAT_0000e89b) {
   DAT_0000e89b = 0;
  }
  sub_FFF46C1A();
  if (cVar1 == '$') {
   DAT_0000dd2d = 0;
   DAT_0000dd2c = '\x05';
  }
  if (DAT_0000dd2c != '\x05') goto code_r0xfff4704e;
  (&DAT_0000dd44)[DAT_0000dd2d] = cVar1;
  DAT_0000dd2d = DAT_0000dd2d + 1;
  if (0x55 < DAT_0000dd2d) break;
  if (cVar1 == '\r') {
   DAT_0000dd2c = '\x06';
  }
 }
 DAT_0000dd2d = 0;
 goto LAB_fff4709d;
code_r0xfff4704e:
 if (DAT_0000dd2c == '\x06') {
  if (cVar1 == '\n') {
   (&DAT_0000dd44)[DAT_0000dd2d] = 10;
   DAT_0000dd2d = DAT_0000dd2d + 1;
   bVar2 = sub_FFF4B068(&DAT_0000dd44);
   if ((bVar2 != 0) && (DAT_0000dd2b == '\0')) {
    sub_FFF4B029(&DAT_0000dd44,DAT_0000dd2d);
   }
   sub_FFF46DA1();
  }
LAB_fff4709d:
  DAT_0000dd2c = '\0';
 }
 goto LAB_fff47015;
}

/* @@ 0xFFF470A6 sub_FFF470A6 | 22B | ghidra | callers(2): sub_FFF470BC, sub_FFF47168 */
char sub_FFF470A6(uint param_1)
{
 char cVar1;
 int iVar2;
 cVar1 = '\0';
 iVar2 = 7;
 do {
  if ((param_1 & 1) != 0) {
   cVar1 = cVar1 + '\x01';
  }
  param_1 = (param_1 & 0xff) >> 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return cVar1;
}

/* @@ 0xFFF470BC sub_FFF470BC | 1452B | ghidra | callers(1): sub_FFF47120 */
void sub_FFF470BC(void)
{
 bool bVar1;
 byte bVar2;
 bVar1 = sub_FFF4F491();
 if (bVar1) {
  sub_FFF47935();
  sub_FFF47967();
  return;
 }
 sub_FFF47422();
 bVar2 = sub_FFF470A6((uint)DAT_0000dd00);
 if (_DAT_000038d2 != 0) {
  if (DAT_0000dd2e == '\x01') {
   sub_FFF47478(bVar2);
   return;
  }
  if (DAT_0000dd2e == '\x02') {
   sub_FFF47547(bVar2);
   return;
  }
  if (DAT_0000dd2e == '\x03') {
   sub_FFF475FD(bVar2);
   return;
  }
  if (DAT_0000dd2e == '\x04') {
   sub_FFF476B4();
   return;
  }
  if (DAT_0000dd2e == '\x05') {
   sub_FFF47770();
   return;
  }
  if (DAT_0000dd2e == '\x06') {
   sub_FFF47803();
   return;
  }
  if (DAT_0000dd2e == '\a') {
   sub_FFF47898();
   return;
  }
 }
 return;
}

/* @@ 0xFFF47120 sub_FFF47120 | 45B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF47120(void)
{
 if (((DAT_0000e1a3 & 0x80) != 0) && ((DAT_000038d2 & 0x80) == 0)) {
  sub_FFF46BE0(&DAT_0000e21b);
  DAT_0000e1a3 = DAT_0000e1a3 & 0x7f;
 }
 sub_FFF4A2C6();
 sub_FFF470BC();
 sub_FFF47168();
 return;
}

/* @@ 0xFFF4714D sub_FFF4714D | 9B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF4714D(undefined1 param_1)
{
 DAT_0000dd2f = param_1;
 return;
}

/* @@ 0xFFF47156 sub_FFF47156 | 9B | ghidra | callers(2): sub_FFF3CD5A, sub_FFF4E555 */
void sub_FFF47156(void)
{
 DAT_0000e1a3 = DAT_0000e1a3 | 0x80;
 return;
}

/* @@ 0xFFF4715F sub_FFF4715F | 9B | ghidra | callers(1): sub_FFF4EE0F */
void sub_FFF4715F(undefined1 param_1)
{
 DAT_0000dd00 = param_1;
 return;
}

/* @@ 0xFFF47168 sub_FFF47168 | 630B | ghidra | callers(1): sub_FFF47120 */
void sub_FFF47168(void)
{
 byte bVar1;
 bool bVar2;
 bVar1 = sub_FFF470A6((uint)DAT_0000dd00);
 if (DAT_00003fce == 0) {
  bVar2 = sub_FFF4F491();
  if (bVar2) {
   DAT_0000e1a4 = '\0';
   if (((DAT_0000e438 & 0x80) == 0) && (DAT_000039c2 != 0)) {
    DAT_000039c4 = 0;
    DAT_0000e438 = DAT_0000e438 | 0x40;
    DAT_00003fce = 2000;
   }
  }
  else if ((((DAT_000038d2 & 0x1e) == 0) && ((DAT_000038d2 & 1) == 0)) &&
      ((DAT_000038d2 & 0x80) == 0)) {
   if (DAT_0000e1a4 != '\0') {
    DAT_0000e1a4 = '\0';
    DAT_000038d3 = DAT_000038d3 & 3;
   }
   if ((DAT_000038d3 & 0xfc) == 0) {
    if (DAT_0000dd30 != '\0') {
     DAT_0000dd37 = 0;
     DAT_000038d3 = DAT_000038d3 | 4;
    }
    if ((1 < bVar1) && (DAT_0000dd31 != '\0')) {
     DAT_0000dd38 = 0;
     DAT_000038d3 = DAT_000038d3 | 8;
    }
    if ((2 < bVar1) && (DAT_0000dd32 != '\0')) {
     DAT_0000dd39 = 0;
     DAT_000038d3 = DAT_000038d3 | 0x10;
    }
    if (DAT_0000e20b == '\0') {
     if ((((DAT_000038d2 & 0x10) == 0) && (3 < bVar1)) && (DAT_0000dd33 != '\0')) {
      DAT_0000dd3a = 0;
      DAT_000038d3 = DAT_000038d3 | 0x20;
     }
    }
    else {
     if (DAT_0000dd33 != '\0') {
      DAT_0000dd3a = 0;
      DAT_000038d3 = DAT_000038d3 | 0x20;
     }
     if (DAT_0000dd34 != '\0') {
      DAT_0000dd3b = 0;
      DAT_000038d3 = DAT_000038d3 | 0x40;
     }
     if (DAT_0000dd35 != '\0') {
      DAT_0000dd3c = 0;
      DAT_000038d3 = DAT_000038d3 | 0x80;
     }
    }
    DAT_0000dd2e = 1;
    DAT_00003fce = 2000;
   }
  }
 }
 bVar2 = sub_FFF54E36();
 if (!bVar2) {
  if ((((DAT_0000e1a2 & 0x10) != 0) && (DAT_0000e9ce == '\0')) && ((DAT_000038d2 & 2) == 0)) {
   DAT_0000dd37 = 0;
   DAT_0000dd30 = '\0';
   DAT_000038d3 = DAT_000038d3 & 0xfb;
   DAT_0000e1a2 = DAT_0000e1a2 & 0xef;
  }
  if (((((DAT_0000e1a2 & 0x20) != 0) && (DAT_0000e9cf == '\0')) && (1 < bVar1)) &&
   ((DAT_000038d2 & 4) == 0)) {
   DAT_0000dd38 = 0;
   DAT_0000dd31 = '\0';
   DAT_000038d3 = DAT_000038d3 & 0xf7;
   DAT_0000e1a2 = DAT_0000e1a2 & 0xdf;
  }
  if ((((DAT_0000e1a2 & 0x40) != 0) && (DAT_0000e9d0 == '\0')) &&
   ((2 < bVar1 && ((DAT_000038d2 & 8) == 0)))) {
   DAT_0000dd39 = 0;
   DAT_0000dd32 = '\0';
   DAT_000038d3 = DAT_000038d3 & 0xef;
   DAT_0000e1a2 = DAT_0000e1a2 & 0xbf;
  }
  if ((((DAT_0000e1a2 & 0x80) != 0) && (DAT_0000e9d1 == '\0')) &&
   (((3 < bVar1 || (DAT_0000e20b != '\0')) && ((DAT_000038d2 & 0x10) == 0)))) {
   DAT_0000dd3a = 0;
   DAT_0000dd33 = 0;
   DAT_0000dd3b = 0;
   DAT_0000dd34 = 0;
   DAT_0000dd3c = 0;
   DAT_0000dd35 = 0;
   DAT_000038d3 = DAT_000038d3 & 0x1f;
   DAT_0000e1a2 = DAT_0000e1a2 & 0x7f;
   return;
  }
 }
 return;
}

/* @@ 0xFFF473DE sub_FFF473DE | 68B | ghidra | callers(2): sub_FFF47422, sub_FFF47935 */
undefined4 sub_FFF473DE(void)
{
 bool bVar2;
 int iVar1;
 undefined4 uVar3;
 uVar3 = 0;
 if ((((DAT_0000c349 != '\0') && (DAT_0000c348 != '\0')) && (bVar2 = sub_FFF54E36(), !bVar2)) &&
  (((DAT_0000e9e1 & 0x80) == 0 &&
   (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_fff9cc91,8), iVar1 != 0)))) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF47422 sub_FFF47422 | 86B | ghidra | callers(1): sub_FFF470BC */
void sub_FFF47422(void)
{
 int iVar1;
 iVar1 = sub_FFF473DE();
 if (((iVar1 == 0) ||
   ((((DAT_000038d3 & 0x3c) == 0 &&
    ((DAT_0000e20b == '\0' || (((DAT_000038d3 & 0x40) == 0 && ((DAT_000038d3 & 0x80) == 0))))))
   || (DAT_00003fd0 != 0)))) || (DAT_00003fcc != 0)) {
  return;
 }
 DAT_00003fce = 2000;
 sub_FFF464C3(1);
 sub_FFF4A252();
 return;
}

/* @@ 0xFFF47478 sub_FFF47478 | 207B | ghidra | callers(0):  */
void sub_FFF47478(byte param_1)
{
 bool bVar1;
 if ((DAT_000038d3 & 4) == 0) {
  if (1 < param_1) {
   DAT_0000dd2e = 2;
   return;
  }
  if (DAT_0000e20b == '\0') {
   return;
  }
 }
 else {
  if (DAT_0000dd30 != DAT_0000dd37) {
   if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
    (bVar1 = sub_FFF464B5(), !bVar1)) {
    return;
   }
   sub_FFF461A7(0xddf0,(byte *)&DAT_0000dd30,(byte *)&DAT_0000dd37);
   DAT_000038d2 = DAT_000038d2 | 2;
   sub_FFF464C3(1);
   DAT_0000e9cd = 0x28;
   return;
  }
  if ((DAT_000038d2 & 2) == 0) {
   return;
  }
  if (DAT_0000e9cd != '\0') {
   return;
  }
  bVar1 = sub_FFF46499();
  if (bVar1) {
   return;
  }
  DAT_000038d3 = DAT_000038d3 & 0xfb;
  DAT_000038d2 = DAT_000038d2 & 0xfd | 1;
  if (1 < param_1) {
   DAT_0000dd2e = 2;
   return;
  }
  if (DAT_0000e20b == '\0') {
   DAT_0000dd2e = 7;
   return;
  }
 }
 DAT_0000dd2e = 4;
 return;
}

/* @@ 0xFFF47547 sub_FFF47547 | 182B | ghidra | callers(0):  */
void sub_FFF47547(byte param_1)
{
 bool bVar1;
 if ((DAT_000038d3 & 8) != 0) {
  if (DAT_0000dd31 != DAT_0000dd38) {
   if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
    (bVar1 = sub_FFF464B5(), !bVar1)) {
    return;
   }
   sub_FFF461A7(0xde9c,(byte *)&DAT_0000dd31,(byte *)&DAT_0000dd38);
   DAT_000038d2 = DAT_000038d2 | 4;
   sub_FFF464C3(1);
   DAT_0000e9cd = 0x28;
   return;
  }
  if ((DAT_000038d2 & 4) == 0) {
   return;
  }
  if (DAT_0000e9cd != '\0') {
   return;
  }
  bVar1 = sub_FFF46499();
  if (bVar1) {
   return;
  }
  DAT_000038d2 = DAT_000038d2 & 0xfb | 1;
  DAT_000038d3 = DAT_000038d3 & 0xf7;
 }
 if (2 < param_1) {
  DAT_0000dd2e = 3;
  return;
 }
 if (DAT_0000e20b == '\0') {
  DAT_0000dd2e = 7;
  return;
 }
 DAT_0000dd2e = 4;
 return;
}

/* @@ 0xFFF475FD sub_FFF475FD | 183B | ghidra | callers(0):  */
void sub_FFF475FD(byte param_1)
{
 bool bVar1;
 if ((DAT_000038d3 & 0x10) != 0) {
  if (DAT_0000dd32 != DAT_0000dd39) {
   if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
    (bVar1 = sub_FFF464B5(), !bVar1)) {
    return;
   }
   sub_FFF461A7(0xdf48,(byte *)&DAT_0000dd32,(byte *)&DAT_0000dd39);
   DAT_000038d2 = DAT_000038d2 | 8;
   sub_FFF464C3(1);
   DAT_0000e9cd = 0x28;
   return;
  }
  if ((DAT_000038d2 & 8) == 0) {
   return;
  }
  if (DAT_0000e9cd != '\0') {
   return;
  }
  bVar1 = sub_FFF46499();
  if (bVar1) {
   return;
  }
  DAT_000038d3 = DAT_000038d3 & 0xef;
  DAT_000038d2 = DAT_000038d2 & 0xf7 | 1;
 }
 if ((param_1 < 4) && (DAT_0000e20b == '\0')) {
  DAT_0000e20b = 0;
  DAT_0000dd2e = 7;
  return;
 }
 DAT_0000dd2e = 4;
 return;
}

/* @@ 0xFFF476B4 sub_FFF476B4 | 188B | ghidra | callers(0):  */
void sub_FFF476B4(void)
{
 bool bVar1;
 if ((DAT_000038d3 & 0x20) == 0) {
  if (DAT_0000e20b != '\0') {
   DAT_0000dd2e = 5;
   return;
  }
 }
 else {
  if (DAT_0000dd33 != '\0') {
   if (DAT_0000dd33 != DAT_0000dd3a) {
    if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
     (bVar1 = sub_FFF464B5(), !bVar1)) {
     return;
    }
    sub_FFF461A7(0xdff4,(byte *)&DAT_0000dd33,(byte *)&DAT_0000dd3a);
    DAT_000038d2 = DAT_000038d2 | 0x10;
    sub_FFF464C3(1);
    DAT_0000e9cd = 0x28;
    return;
   }
   if ((DAT_000038d2 & 0x10) == 0) {
    return;
   }
   if (DAT_0000e9cd != '\0') {
    return;
   }
   bVar1 = sub_FFF46499();
   if (bVar1) {
    return;
   }
  }
  DAT_000038d3 = DAT_000038d3 & 0xdf;
  if (DAT_0000e20b != '\0') {
   DAT_000038d2 = DAT_000038d2 | 1;
   DAT_0000dd2e = 5;
   return;
  }
  DAT_000038d2 = DAT_000038d2 & 0xef | 1;
 }
 DAT_0000dd2e = 7;
 return;
}

/* @@ 0xFFF47770 sub_FFF47770 | 147B | ghidra | callers(0):  */
void sub_FFF47770(void)
{
 bool bVar1;
 if ((DAT_000038d3 & 0x40) != 0) {
  if (DAT_0000dd34 != '\0') {
   if (DAT_0000dd34 != DAT_0000dd3b) {
    if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
     (bVar1 = sub_FFF464B5(), !bVar1)) {
     return;
    }
    sub_FFF461A7(0xe0a0,(byte *)&DAT_0000dd34,(byte *)&DAT_0000dd3b);
    DAT_000038d2 = DAT_000038d2 | 0x10;
    sub_FFF464C3(1);
    DAT_0000e9cd = 0x28;
    return;
   }
   if ((DAT_000038d2 & 0x10) == 0) {
    return;
   }
   if (DAT_0000e9cd != '\0') {
    return;
   }
   bVar1 = sub_FFF46499();
   if (bVar1) {
    return;
   }
  }
  DAT_000038d3 = DAT_000038d3 & 0xbf;
  DAT_000038d2 = DAT_000038d2 | 1;
 }
 DAT_0000dd2e = 6;
 return;
}

/* @@ 0xFFF47803 sub_FFF47803 | 149B | ghidra | callers(0):  */
void sub_FFF47803(void)
{
 bool bVar1;
 if ((DAT_000038d3 & 0x80) != 0) {
  if (DAT_0000dd35 != '\0') {
   if (DAT_0000dd35 != DAT_0000dd3c) {
    if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
     (bVar1 = sub_FFF464B5(), !bVar1)) {
     return;
    }
    sub_FFF461A7(0xe14c,(byte *)&DAT_0000dd35,(byte *)&DAT_0000dd3c);
    DAT_000038d2 = DAT_000038d2 | 0x10;
    sub_FFF464C3(1);
    DAT_0000e9cd = 0x28;
    return;
   }
   if ((DAT_000038d2 & 0x10) == 0) {
    return;
   }
   if (DAT_0000e9cd != '\0') {
    return;
   }
   bVar1 = sub_FFF46499();
   if (bVar1) {
    return;
   }
  }
  DAT_000038d3 = DAT_000038d3 & 0x7f;
  DAT_000038d2 = DAT_000038d2 | 1;
 }
 DAT_0000dd2e = 7;
 DAT_000038d2 = DAT_000038d2 & 0xef;
 return;
}

/* @@ 0xFFF47898 sub_FFF47898 | 157B | ghidra | callers(0):  */
void sub_FFF47898(void)
{
 bool bVar1;
 if ((DAT_000038d2 & 1) != 0) {
  if (DAT_0000dd36 != DAT_0000dd3d) {
   if ((((DAT_0000db71 & 0x80) == 0) || (DAT_0000dd2f == '\0')) &&
    (bVar1 = sub_FFF464B5(), !bVar1)) {
    return;
   }
   sub_FFF461A7(0xe21b,(byte *)&DAT_0000dd36,(byte *)&DAT_0000dd3d);
   DAT_000038d2 = DAT_000038d2 | 0x80;
   sub_FFF464C3(1);
   DAT_0000e9cd = 0x28;
   return;
  }
  if ((DAT_000038d2 & 0x80) == 0) {
   return;
  }
  if (DAT_0000e9cd != '\0') {
   return;
  }
  bVar1 = sub_FFF46499();
  if (bVar1) {
   return;
  }
  sub_FFF464C3(0);
  DAT_0000dd3d = '\0';
  DAT_000038d2 = DAT_000038d2 & 0x7e;
 }
 DAT_0000dd2e = 1;
 return;
}

/* @@ 0xFFF47935 sub_FFF47935 | 50B | ghidra | callers(1): sub_FFF470BC */
void sub_FFF47935(void)
{
 int iVar1;
 iVar1 = sub_FFF473DE();
 if ((((iVar1 == 0) || ((DAT_0000e438 & 0x40) == 0)) || (DAT_00003fd0 != 0)) || (DAT_00003fcc != 0)
  ) {
  return;
 }
 sub_FFF464C3(1);
 sub_FFF4A252();
 return;
}

/* @@ 0xFFF47967 sub_FFF47967 | 139B | ghidra | callers(0):  */
void sub_FFF47967(void)
{
 bool bVar1;
 if ((DAT_0000e438 & 0x40) != 0) {
  if (DAT_000039c2 == DAT_000039c4) {
   if ((((DAT_0000e438 & 0x80) != 0) && (DAT_0000e9cd == '\0')) &&
    (bVar1 = sub_FFF46499(), !bVar1)) {
    sub_FFF464C3(0);
    DAT_0000e438 = DAT_0000e438 & 0x3f;
   }
  }
  else if ((((DAT_0000db71 & 0x80) != 0) && (DAT_0000dd2f != '\0')) ||
      (bVar1 = sub_FFF464B5(), bVar1)) {
   sub_FFF46211(0xe43a,(ushort *)&DAT_000039c2,(ushort *)&DAT_000039c4);
   DAT_0000e438 = DAT_0000e438 | 0x80;
   sub_FFF464C3(1);
   DAT_0000e9cd = 0x28;
   return;
  }
 }
 return;
}

/* @@ 0xFFF479F2 sub_FFF479F2 | 56B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF479F2(void)
{
 DAT_0000e435 = 0;
 DAT_0000e436 = 0;
 DAT_0000e24d = 0;
 DAT_000039ac = 0;
 DAT_0000e1a5 = 0;
 DAT_0000e1a6 = DAT_0000e1a6 & 0x1f;
 return;
}

/* @@ 0xFFF47A2A sub_FFF47A2A | 52B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF47A2A(undefined1 *param_1,uint param_2)
{
 undefined1 uVar1;
 uint uVar2;
 int iVar3;
 uVar2 = (uint)DAT_0000e435;
 for (iVar3 = 0; iVar3 < (int)(param_2 & 0xffff); iVar3 = iVar3 + 1) {
  uVar1 = *param_1;
  param_1 = param_1 + 1;
  (&DAT_0000e1a7)[uVar2] = uVar1;
  DAT_0000e435 = (char)uVar2 + 1;
  uVar2 = (uint)DAT_0000e435;
  if (99 < uVar2) {
   uVar2 = 0;
   DAT_0000e435 = 0;
  }
 }
 return;
}

/* @@ 0xFFF47A83 sub_FFF47A83 | 144B | ghidra | callers(1): sub_FFF47B13 | strings: $$CRC         */
void sub_FFF47A83(void)
{
 int iVar1;
 uint uVar2;
 uVar2 = (uint)DAT_000039ac;
 if (0x14e < uVar2) {
  uVar2 = 0;
  DAT_000039ac = 0;
  DAT_0000e1a5 = DAT_0000e1a5 & 0xfd;
 }
 if (uVar2 < 2) {
  return;
 }
 if ((DAT_0000e1a5 & 2) == 0) {
  if (uVar2 < 5) {
   iVar1 = sub_FFF7B5FB(&DAT_0000e2b5,"$$CRC        ",uVar2);
   if (iVar1 == 0) goto LAB_fff47aea;
  }
  else {
   iVar1 = sub_FFF7B5FB(&DAT_0000e2b5,"$$CRC        ",5);
   if (iVar1 == 0) {
    DAT_0000e1a5 = DAT_0000e1a5 | 2;
    goto LAB_fff47aea;
   }
  }
  uVar2 = (uint)DAT_000039ac;
  DAT_000039ac = (ushort)((&DAT_0000e2b4)[uVar2] == '$');
  if ((&DAT_0000e2b4)[uVar2] == '$') {
   DAT_0000e2b5 = 0x24;
  }
 }
LAB_fff47aea:
 if (((DAT_0000e1a5 & 2) != 0) && ((&DAT_0000e2b4)[DAT_000039ac] == '\r')) {
  sub_FFF499A6();
  DAT_0000e24d = 0;
  DAT_000039ac = 0;
  DAT_0000e1a5 = DAT_0000e1a5 & 0xed;
 }
 return;
}

/* @@ 0xFFF47B13 sub_FFF47B13 | 312B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF47B13(void)
{
 uint uVar1;
 undefined1 uVar2;
 int iVar3;
 undefined1 *puVar4;
 undefined1 *puVar5;
 uint uVar6;
 do {
  if ((uint)DAT_0000e436 == (uint)DAT_0000e435) {
   if (((DAT_0000e1a5 & 8) != 0) && (DAT_00003fd4 == 0)) {
    DAT_0000e1a5 = DAT_0000e1a5 & 0xf7;
    sub_FFF4694A();
    DAT_00000ba0 = 1;
   }
   return;
  }
  uVar2 = (&DAT_0000e1a7)[DAT_0000e436];
  DAT_0000e436 = DAT_0000e436 + 1;
  (&DAT_0000e24e)[DAT_0000e24d] = uVar2;
  uVar6 = DAT_0000e24d + 1;
  uVar1 = uVar6 & 0xff;
  DAT_0000e24d = (byte)uVar6;
  if (99 < DAT_0000e436) {
   DAT_0000e436 = 0;
  }
  if (uVar1 < 0x55) {
   if (((1 < uVar1) && ((&DAT_0000e24c)[uVar1] == '\r')) && ((&DAT_0000e24d)[uVar1] == '\n')) {
    if (DAT_0000e24e == '$') {
     sub_FFF47C26();
    }
    else {
     if ((((DAT_0000e1a5 & 0x10) != 0) && (uVar1 == 0x1f)) &&
      (iVar3 = sub_FFF48087(), iVar3 == 0)) {
      puVar4 = &DAT_00000b70;
      for (iVar3 = 0x2b; iVar3 != 0; iVar3 = iVar3 + -1) {
       *puVar4 = 0x20;
       puVar4 = puVar4 + 1;
      }
      puVar4 = &DAT_00000b70;
      puVar5 = &DAT_0000e257;
      for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
       *puVar4 = *puVar5;
       puVar4 = puVar4 + 1;
       puVar5 = puVar5 + 1;
      }
      puVar4 = &DAT_00000b48;
      DAT_00000b50 = 0x20;
      puVar5 = &DAT_0000e24e;
      for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
       *puVar4 = *puVar5;
       puVar4 = puVar4 + 1;
       puVar5 = puVar5 + 1;
      }
      DAT_0000e1a5 = DAT_0000e1a5 | 8;
      DAT_00003fd4 = 0xe10;
      sub_FFF46A7B();
      DAT_0000e6d4 = 1;
      sub_FFF4DE08();
      if (DAT_0000e9d4 == '\0') {
       DAT_0000e9d4 = '\x1e';
       sub_FFF4A675();
       DAT_0000e6d4 = 0;
       sub_FFF58381();
       sub_FFF4B6C2();
      }
     }
     DAT_0000e1a5 = DAT_0000e1a5 & 0xef;
    }
    goto LAB_fff47bf9;
   }
  }
  else {
LAB_fff47bf9:
   DAT_0000e24d = 0;
  }
  (&DAT_0000e2b5)[DAT_000039ac] = uVar2;
  DAT_000039ac = DAT_000039ac + 1;
  sub_FFF47A83();
 } while( true );
}

/* @@ 0xFFF47C26 sub_FFF47C26 | 498B | ghidra | callers(1): sub_FFF47B13 | strings: GLL,GGA,RMC,GSA,VTG,ZDA,GSV,           */
void sub_FFF47C26(void)
{
 int iVar1;
 char cVar2;
 uint local_10;
 DAT_0000e1a5 = DAT_0000e1a5 & 0xef;
 iVar1 = sub_FFF7B5FB(&DAT_0000e251,"GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          ",4);
 if (iVar1 == 0) {
  DAT_0000e1a5 = DAT_0000e1a5 | 0x10;
  iVar1 = sub_FFF47F2A(&DAT_0000e24e,(uint)DAT_0000e24d,&DAT_0000dd14,(undefined1 *)0x0);
  if (iVar1 != 0) {
   return;
  }
  sub_FFF4AA7D((undefined2 *)&DAT_00000b9c,0xe24e,'\x05');
  DAT_00000b9b = 0xff;
  sub_FFF35CF7();
  sub_FFF48B30(&DAT_00000b51,4,0xe24e,'\x01');
  cVar2 = '\x03';
 }
 else {
  iVar1 = sub_FFF7B5FB(&DAT_0000e251,"GGA,RMC,GSA,VTG,ZDA,GSV,          ",4);
  if (iVar1 == 0) {
   DAT_0000e1a5 = DAT_0000e1a5 | 0x10;
   iVar1 = sub_FFF47EA3(&DAT_0000e24e,(uint)DAT_0000e24d,&DAT_0000dd14,(undefined1 *)0x0);
   if (iVar1 != 0) {
    return;
   }
   sub_FFF4A938((int *)&local_10,0xe24e,'\t');
   if (local_10 != 0x7fffffff) {
    DAT_00000b6c = sub_FFF4A921(local_10);
   }
   sub_FFF4AA7D((undefined2 *)&DAT_00000b9c,0xe24e,'\x01');
   DAT_00000b9b = 0xff;
   sub_FFF35CF7();
   sub_FFF48B30(&DAT_00000b51,4,0xe24e,'\x02');
   cVar2 = '\x04';
  }
  else {
   iVar1 = sub_FFF7B5FB(&DAT_0000e251,"RMC,GSA,VTG,ZDA,GSV,          ",4);
   if (iVar1 != 0) {
    iVar1 = sub_FFF7B5FB(&DAT_0000e251,"VTG,ZDA,GSV,          ",4);
    if (iVar1 == 0) {
     DAT_0000e1a5 = DAT_0000e1a5 | 0x10;
     iVar1 = sub_FFF47FB5(&DAT_0000e24e,(uint)DAT_0000e24d);
     if (iVar1 == 0) {
      sub_FFF4A6F7((short *)((int)&DAT_00000b68 + 2),0xe24e,'\x05');
      sub_FFF4A7D6((ushort *)&DAT_00000b68,0xe24e,'\x01');
      return;
     }
    }
    else {
     iVar1 = sub_FFF7B5FB(&DAT_0000e251,"GSA,VTG,ZDA,GSV,          ",4);
     if ((iVar1 == 0) || (iVar1 = sub_FFF7B5FB(&DAT_0000e251,"GSV,          ",4), iVar1 == 0))
     {
      DAT_0000e1a5 = DAT_0000e1a5 | 0x10;
     }
    }
    return;
   }
   DAT_0000e1a5 = DAT_0000e1a5 | 0x10;
   iVar1 = sub_FFF47E18(&DAT_0000e24e,(uint)DAT_0000e24d,&DAT_0000dd14,(undefined1 *)0x0);
   if (iVar1 != 0) {
    return;
   }
   sub_FFF4A6F7((short *)((int)&DAT_00000b68 + 2),0xe24e,'\a');
   sub_FFF4A7D6((ushort *)&DAT_00000b68,0xe24e,'\b');
   sub_FFF4AA7D((undefined2 *)&DAT_00000b9c,0xe24e,'\x01');
   sub_FFF4AB39(&DAT_00000b9b,0xe24e,'\t');
   sub_FFF35CF7();
   sub_FFF48B30(&DAT_00000b51,4,0xe24e,'\x03');
   cVar2 = '\x05';
  }
 }
 sub_FFF48B30(&DAT_00000b5a,5,0xe24e,cVar2);
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF47E18 sub_FFF47E18 | 139B | ghidra | callers(2): sub_FFF47C26, sub_FFF4804F */
undefined4 sub_FFF47E18(byte *param_1,uint param_2,char *param_3,undefined1 *param_4)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 puVar1 = &DAT_0000e2a2;
 puVar2 = &DAT_fff9cc91;
 for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar4 = sub_FFF480C4(param_1,param_2 & 0xff);
 if (iVar4 != 1) {
  iVar4 = sub_FFF48109((int)param_1,'\x02','V');
  if (iVar4 == 1) {
   if (param_4 != (undefined1 *)0x0) {
    *param_4 = 1;
   }
  }
  else {
   iVar4 = sub_FFF48131((int)param_1,'\x03');
   if ((iVar4 != 1) && (iVar4 = sub_FFF48264((int)param_1,'\x05'), iVar4 != 1)) {
    if (param_4 != (undefined1 *)0x0) {
     iVar4 = sub_FFF48109((int)param_1,'\x02','A');
     if (iVar4 != 1) {
      return 1;
     }
     *param_4 = 2;
    }
    iVar4 = sub_FFF7B5FB(&DAT_0000e2a2,param_3,0x13);
    if (iVar4 == 0) {
     return 0;
    }
    pcVar3 = &DAT_0000e2a2;
    for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
     *param_3 = *pcVar3;
     param_3 = param_3 + 1;
     pcVar3 = pcVar3 + 1;
    }
    return 0;
   }
  }
 }
 return 1;
}

/* @@ 0xFFF47EA3 sub_FFF47EA3 | 135B | ghidra | callers(2): sub_FFF47C26, sub_FFF4801B */
undefined4 sub_FFF47EA3(byte *param_1,uint param_2,char *param_3,undefined1 *param_4)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 puVar1 = &DAT_0000e2a2;
 puVar2 = &DAT_fff9cc91;
 for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar4 = sub_FFF480C4(param_1,param_2 & 0xff);
 if (iVar4 != 1) {
  iVar4 = sub_FFF48109((int)param_1,'\x06','0');
  if ((iVar4 == 1) || (iVar4 = sub_FFF48109((int)param_1,'\x06','6'), iVar4 == 1)) {
   if (param_4 != (undefined1 *)0x0) {
    *param_4 = 1;
   }
  }
  else {
   iVar4 = sub_FFF48131((int)param_1,'\x02');
   if ((iVar4 != 1) && (iVar4 = sub_FFF48264((int)param_1,'\x04'), iVar4 != 1)) {
    if (param_4 != (undefined1 *)0x0) {
     *param_4 = 2;
    }
    iVar4 = sub_FFF7B5FB(&DAT_0000e2a2,param_3,0x13);
    if (iVar4 != 0) {
     pcVar3 = &DAT_0000e2a2;
     for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
      *param_3 = *pcVar3;
      param_3 = param_3 + 1;
      pcVar3 = pcVar3 + 1;
     }
    }
    return 0;
   }
  }
 }
 return 1;
}

/* @@ 0xFFF47F2A sub_FFF47F2A | 139B | ghidra | callers(2): sub_FFF47C26, sub_FFF47FE7 */
undefined4 sub_FFF47F2A(byte *param_1,uint param_2,char *param_3,undefined1 *param_4)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 puVar1 = &DAT_0000e2a2;
 puVar2 = &DAT_fff9cc91;
 for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar4 = sub_FFF480C4(param_1,param_2 & 0xff);
 if (iVar4 != 1) {
  iVar4 = sub_FFF48109((int)param_1,'\x06','V');
  if (iVar4 == 1) {
   if (param_4 != (undefined1 *)0x0) {
    *param_4 = 1;
   }
  }
  else {
   iVar4 = sub_FFF48131((int)param_1,'\x01');
   if ((iVar4 != 1) && (iVar4 = sub_FFF48264((int)param_1,'\x03'), iVar4 != 1)) {
    if (param_4 != (undefined1 *)0x0) {
     iVar4 = sub_FFF48109((int)param_1,'\x06','A');
     if (iVar4 != 1) {
      return 1;
     }
     *param_4 = 2;
    }
    iVar4 = sub_FFF7B5FB(&DAT_0000e2a2,param_3,0x13);
    if (iVar4 == 0) {
     return 0;
    }
    pcVar3 = &DAT_0000e2a2;
    for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
     *param_3 = *pcVar3;
     param_3 = param_3 + 1;
     pcVar3 = pcVar3 + 1;
    }
    return 0;
   }
  }
 }
 return 1;
}

/* @@ 0xFFF47FB5 sub_FFF47FB5 | 50B | ghidra | callers(2): sub_FFF47C26, sub_FFF48E5B */
undefined4 sub_FFF47FB5(byte *param_1,uint param_2)
{
 int iVar1;
 iVar1 = sub_FFF480C4(param_1,param_2 & 0xff);
 if (((iVar1 == 1) || (iVar1 = sub_FFF48109((int)param_1,'\t','N'), iVar1 == 1)) ||
  (iVar1 = sub_FFF48109((int)param_1,'\t','E'), iVar1 == 1)) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF47FE7 sub_FFF47FE7 | 52B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF47FE7(byte *param_1,uint param_2,char *param_3,char *param_4)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF47F2A(param_1,param_2 & 0xff,param_3,param_4);
 uVar2 = 0;
 if ((iVar1 == 0) && (iVar1 = sub_FFF48EA2((int)param_1), iVar1 == 0)) {
  uVar2 = 1;
 }
 if ((*param_4 == '\x01') && ((DAT_0000e1a6 & 0x20) == 0)) {
  DAT_0000e1a6 = DAT_0000e1a6 | 0x20;
  *param_4 = '\0';
 }
 return uVar2;
}

/* @@ 0xFFF4801B sub_FFF4801B | 52B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF4801B(byte *param_1,uint param_2,char *param_3,char *param_4)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF47EA3(param_1,param_2 & 0xff,param_3,param_4);
 uVar2 = 0;
 if ((iVar1 == 0) && (iVar1 = sub_FFF48EDC((int)param_1), iVar1 == 0)) {
  uVar2 = 1;
 }
 if ((*param_4 == '\x01') && ((DAT_0000e1a6 & 0x40) == 0)) {
  DAT_0000e1a6 = DAT_0000e1a6 | 0x40;
  *param_4 = '\0';
 }
 return uVar2;
}

/* @@ 0xFFF4804F sub_FFF4804F | 56B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF4804F(byte *param_1,byte param_2,char *param_3,char *param_4)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF47E18(param_1,(uint)param_2,param_3,param_4);
 uVar2 = 0;
 if ((iVar1 == 0) && (iVar1 = sub_FFF48F53((int)param_1,param_2), iVar1 == 0)) {
  uVar2 = 1;
 }
 if ((*param_4 == '\x01') && ((DAT_0000e1a6 & 0x80) == 0)) {
  DAT_0000e1a6 = DAT_0000e1a6 | 0x80;
  *param_4 = '\0';
 }
 return uVar2;
}

/* @@ 0xFFF48087 sub_FFF48087 | 61B | ghidra | callers(1): sub_FFF47B13 */
undefined4 sub_FFF48087(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_0000e256 == ',') &&
  (((DAT_0000e26b == '\r' || (DAT_0000e26c == '\n')) &&
   (iVar1 = sub_FFF442F7(&DAT_0000e24e,8), iVar1 == 0)))) {
  sub_FFF46690(&DAT_0000e257,0x14);
 }
 else {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF480C4 sub_FFF480C4 | 69B | ghidra | callers(7): sub_FFF47E18, sub_FFF47EA3, sub_FFF47F2A, sub_FFF47FB5, sub_FFF48D34 */
undefined4 sub_FFF480C4(byte *param_1,uint param_2)
{
 int iVar1;
 byte *pbVar2;
 byte bVar3;
 byte local_c [4];
 bVar3 = 0;
 iVar1 = 0;
 while( true ) {
  pbVar2 = param_1 + 1;
  if ((int)(param_2 & 0xff) <= iVar1) {
   return 1;
  }
  if (*pbVar2 == 0xd) {
   return 0;
  }
  if (*pbVar2 == 0x2a) break;
  iVar1 = iVar1 + 1;
  bVar3 = bVar3 ^ *pbVar2;
  param_1 = pbVar2;
 }
 iVar1 = sub_FFF4995F(param_1 + 2,local_c,1);
 if (iVar1 != 0) {
  return 1;
 }
 if (bVar3 == local_c[0]) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF48109 sub_FFF48109 | 40B | ghidra | callers(4): sub_FFF47E18, sub_FFF47EA3, sub_FFF47F2A, sub_FFF47FB5 */
undefined4 sub_FFF48109(int param_1,char param_2,char param_3)
{
 char cVar1;
 uint uVar2;
 undefined4 uVar3;
 uVar2 = sub_FFF48627(param_1,param_2);
 uVar3 = 1;
 if (((uVar2 != 0xff) && (cVar1 = *(char *)(param_1 + uVar2 + 1), cVar1 != ',')) &&
  (cVar1 != param_3)) {
  uVar3 = 0;
 }
 return uVar3;
}

