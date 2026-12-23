/* @@ 0xFFF4490E sub_FFF4490E | 128B | ghidra | callers(1): sub_FFF43F29 */
undefined4 sub_FFF4490E(char param_1)
{
 char cVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 undefined4 uVar5;
 cVar2 = sub_FFF4475F();
 uVar5 = 0;
 if (cVar2 == '\x02') {
  if (param_1 != '\0') {
   if ((DAT_0000dbc0 & 1) == 0) {
    DAT_0000e9e2 = DAT_0000e9e2 & 0xdf;
   }
   else {
    DAT_0000e9e2 = DAT_0000e9e2 | 0x20;
   }
   if ((DAT_0000dbc1 & 1) == 0) {
    DAT_0000e9e2 = DAT_0000e9e2 & 0xef;
   }
   else {
    DAT_0000e9e2 = DAT_0000e9e2 | 0x10;
   }
   if ((DAT_0000dbc2 & 0x80) == 0) {
    DAT_0000e9e3 = DAT_0000e9e3 & 0xfe;
   }
   else {
    DAT_0000e9e3 = DAT_0000e9e3 | 1;
   }
   if ((DAT_0000dbc2 & 0x40) == 0) {
    DAT_0000e9e2 = DAT_0000e9e2 & 0xbf;
   }
   else {
    DAT_0000e9e2 = DAT_0000e9e2 | 0x40;
   }
   sub_FFF45465((uint)((DAT_0000dbc2 & 0x20) != 0));
   puVar1 = &DAT_0000dbb6;
   puVar3 = &DAT_0000dbc3;
   uVar5 = 1;
   for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   sub_FFF45519(DAT_0000dbcb);
   sub_FFF45FD5();
   sub_FFF4DE08();
  }
 }
 else if ((cVar2 == '\x01') && (param_1 != '\0')) {
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF4498E sub_FFF4498E | 14B | ghidra | callers(2): sub_FFF3D613, sub_FFF6D983 */
bool sub_FFF4498E(void)
{
 return DAT_0000dbbf != '\0';
}

/* @@ 0xFFF4499C sub_FFF4499C | 25B | ghidra | callers(1): sub_FFF1C6B9 */
undefined1 sub_FFF4499C(void)
{
 undefined1 local_4 [4];
 sub_FFF175AE(0x1fbc1,local_4,1);
 return local_4[0];
}

/* @@ 0xFFF449B5 sub_FFF449B5 | 27B | ghidra | callers(2): sub_FFF1C6B9, sub_FFF4DBF6 */
bool sub_FFF449B5(undefined3 param_1)
{
 bool bVar1;
 byte local_4;
 undefined3 uStack_3;
 _local_4 = CONCAT13((char)param_1,param_1);
 bVar1 = sub_FFF1754D(0x1fbc1,&local_4,1);
 return bVar1;
}

/* @@ 0xFFF449D0 sub_FFF449D0 | 23B | ghidra | callers(2): sub_FFF1C6B9, sub_FFF4DBF6 */
void sub_FFF449D0(char param_1)
{
 if (param_1 == '\0') {
  DAT_0000db7e = DAT_0000db7e & 0xfb;
  return;
 }
 DAT_0000db7e = DAT_0000db7e | 4;
 return;
}

/* @@ 0xFFF449E7 sub_FFF449E7 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF449E7(byte *param_1,int param_2)
{
 byte bVar1;
 int iVar2;
 iVar2 = 0;
 while( true ) {
  if (param_2 <= iVar2) {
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

/* @@ 0xFFF44A15 sub_FFF44A15 | 45B | ghidra | callers(1): sub_FFF4A2C6 */
undefined2 sub_FFF44A15(byte *param_1,int param_2)
{
 byte bVar1;
 uint uVar2;
 DAT_0000376e = 0xffff;
 for (uVar2 = (param_2 - (int)param_1) + 1; (uVar2 & 0xffff) != 0; uVar2 = (uVar2 & 0xffff) - 1) {
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  sub_FFF44A42((uint)bVar1);
 }
 return DAT_0000376e;
}

/* @@ 0xFFF44A42 sub_FFF44A42 | 33B | ghidra | callers(2): sub_FFF44A15, sub_FFF499A6 */
void sub_FFF44A42(uint param_1)
{
 DAT_0000376e = DAT_0000376e >> 8 ^
        *(ushort *)((int)&PTR_DAT_fff8d142 + ((DAT_0000376e ^ param_1) & 0xff) * 2);
 return;
}

/* @@ 0xFFF44A63 sub_FFF44A63 | 11B | ghidra | callers(1): sub_FFF499A6 */
void sub_FFF44A63(void)
{
 DAT_0000376e = 0xffff;
 return;
}

/* @@ 0xFFF44A6E sub_FFF44A6E | 9B | ghidra | callers(1): sub_FFF499A6 */
undefined2 sub_FFF44A6E(void)
{
 return DAT_0000376e;
}

/* @@ 0xFFF44A77 sub_FFF44A77 | 30B | ghidra | callers(0):  */
byte sub_FFF44A77(byte param_1,byte *param_2)
{
 byte bVar1;
 bool bVar2;
 bVar1 = *param_2;
 bVar2 = (bVar1 & 0x40) != 0;
 if ((bVar1 & 8) != 0) {
  bVar2 = !bVar2;
 }
 *param_2 = bVar1 * '\x02' + bVar2;
 return param_1 & 1 ^ bVar2;
}

/* @@ 0xFFF44A95 sub_FFF44A95 | 137B | ghidra | callers(0):  */
void sub_FFF44A95(undefined1 *param_1,byte *param_2,ushort param_3)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 undefined1 *puVar6;
 ushort uVar7;
 ushort uVar8;
 uint uVar9;
 int iVar10;
 uVar9 = 0;
 uVar1 = 0;
 uVar5 = 0;
 iVar10 = 0;
 uVar8 = 0;
 uVar7 = 0;
 do {
  uVar4 = 0;
  uVar2 = uVar1;
  puVar6 = param_1;
  if (uVar8 != (param_3 & 0xff)) {
   uVar4 = (uint)*param_2;
   param_2 = param_2 + 1;
  }
  do {
   uVar1 = uVar9;
   uVar3 = uVar5 << 1;
   if (3 < uVar5) {
    uVar3 = (uVar5 - 4) * 2;
   }
   uVar9 = uVar4 & 1;
   uVar5 = uVar5 + 1 & 0xff;
   iVar10 = iVar10 + ((uVar1 ^ uVar2 ^ uVar9) << (uVar3 & 0x1f)) +
       ((uVar2 ^ uVar9) << ((uVar3 & 0xff) + 1 & 0x1f));
   uVar4 = uVar4 >> 1;
   if ((uVar5 == 4) || (uVar5 == 8)) {
    param_1 = puVar6 + 1;
    *puVar6 = (char)iVar10;
    iVar10 = 0;
    if (uVar5 == 8) {
     uVar8 = uVar7 + 1;
     uVar5 = 0;
     uVar7 = uVar8;
     break;
    }
   }
   else {
    param_1 = puVar6;
    if ((uVar5 == 2) && (uVar8 == (param_3 & 0xff))) {
     *puVar6 = (char)iVar10;
     return;
    }
   }
   uVar2 = uVar1;
   puVar6 = param_1;
  } while (uVar5 != 0);
 } while( true );
}

/* @@ 0xFFF44B1E sub_FFF44B1E | 196B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF44BE2 */
void sub_FFF44B1E(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dbcd;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbd2;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 _DAT_0000dbe0 = 0;
 DAT_0000dbe2 = 0;
 DAT_0000dbe4 = 0;
 puVar1 = &DAT_0000dbe5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbed;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbf5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbfd;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dc09;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dc0b = 0;
 DAT_0000dc0c = 0xff;
 DAT_0000dc0d = 0;
 puVar1 = &DAT_0000dc0e;
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_000037da = 0;
 puVar1 = &DAT_0000dc19;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dc25;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dbd0 = DAT_0000dbd0 & 3;
 DAT_0000dbd1 = 0;
 return;
}

/* @@ 0xFFF44BE2 sub_FFF44BE2 | 396B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF44BE2(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dc61;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dc64 = 1;
 DAT_0000dc62 = DAT_0000dc62 | 3;
 DAT_0000dc65 = 0x34;
 puVar1 = &DAT_0000dc6a;
 DAT_0000dc66 = 0x31;
 _DAT_0000dc67 = 0;
 DAT_0000dc69 = 0;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dc72;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dc7a;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dc82;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dc8e = 0xfe;
 DAT_0000dc8f = 0;
 puVar1 = &DAT_0000dc90;
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_000037de = 0;
 puVar1 = &DAT_0000dc95;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dc9b._0_1_ = 0;
 DAT_0000dc9b._1_1_ = 0;
 DAT_0000dc9d._0_1_ = 0;
 DAT_0000dc9d._1_1_ = 0;
 puVar1 = &DAT_0000dca3;
 DAT_0000dc9f._0_1_ = 0;
 DAT_0000dc9f._1_1_ = 0;
 DAT_0000dca1 = 0;
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dca8;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 _DAT_000037e0 = 0x60000000;
 _DAT_000037e4 = 0x2af8000a;
 _DAT_000037e8 = 0x500050;
 _DAT_000037ec = &DAT_00010001;
 _DAT_000037f0 = 0x2780001;
 _DAT_000037f4 = 0x30005;
 DAT_000037f8 = 2;
 DAT_0000dcb4 = 0;
 DAT_0000dcb6 = 0;
 puVar1 = &DAT_0000dbd4;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 sub_FFF44B1E();
 _DAT_00003772 = 0;
 DAT_00003776 = 0;
 _DAT_000037d2 = 0;
 _DAT_000037d6 = 0xff;
 DAT_0000dc5f = 0;
 DAT_0000dc60 = 0x10;
 return;
}

/* @@ 0xFFF44D6E sub_FFF44D6E | 26B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF44D6E(undefined1 param_1)
{
 DAT_0000dc64 = param_1;
 DAT_0000dc5f = 0;
 DAT_0000dc61 = DAT_0000dc61 | 0x80;
 return;
}

/* @@ 0xFFF44D88 sub_FFF44D88 | 31B | ghidra | callers(0):  */
void sub_FFF44D88(byte param_1)
{
 if (((DAT_0000dc65 & 0x80) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc65 = DAT_0000dc65 & 0x7f;
  }
  else {
   DAT_0000dc65 = DAT_0000dc65 | 0x80;
  }
 }
 return;
}

/* @@ 0xFFF44DA7 sub_FFF44DA7 | 31B | ghidra | callers(0):  */
void sub_FFF44DA7(byte param_1)
{
 if (((DAT_0000dc65 & 0x40) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc65 = DAT_0000dc65 & 0xbf;
  }
  else {
   DAT_0000dc65 = DAT_0000dc65 | 0x40;
  }
 }
 return;
}

/* @@ 0xFFF44DC6 sub_FFF44DC6 | 31B | ghidra | callers(0):  */
void sub_FFF44DC6(byte param_1)
{
 if (((DAT_0000dc65 & 0x20) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc65 = DAT_0000dc65 & 0xdf;
  }
  else {
   DAT_0000dc65 = DAT_0000dc65 | 0x20;
  }
 }
 return;
}

/* @@ 0xFFF44DE5 sub_FFF44DE5 | 31B | ghidra | callers(1): sub_FFF4EDBF */
void sub_FFF44DE5(byte param_1)
{
 if (((DAT_0000dc65 & 0x10) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc65 = DAT_0000dc65 & 0xef;
  }
  else {
   DAT_0000dc65 = DAT_0000dc65 | 0x10;
  }
 }
 return;
}

/* @@ 0xFFF44E04 sub_FFF44E04 | 31B | ghidra | callers(1): sub_FFF4ECED */
void sub_FFF44E04(byte param_1)
{
 if (((DAT_0000dc65 & 8) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc65 = DAT_0000dc65 & 0xf7;
  }
  else {
   DAT_0000dc65 = DAT_0000dc65 | 8;
  }
 }
 return;
}

/* @@ 0xFFF44E23 sub_FFF44E23 | 19B | ghidra | callers(3): sub_FFF4DD8B, sub_FFF4E683, sub_FFF4EDE1 */
void sub_FFF44E23(void)
{
 DAT_0000dc65 = DAT_0000dc65 | 4;
 DAT_0000dc61 = DAT_0000dc61 | 0x40;
 sub_FFF45FF2();
 return;
}

/* @@ 0xFFF44E36 sub_FFF44E36 | 17B | ghidra | callers(2): sub_FFF4E93D, sub_FFF4EB2B */
void sub_FFF44E36(void)
{
 DAT_0000dc65 = DAT_0000dc65 | 2;
 DAT_0000dc61 = DAT_0000dc61 | 0x40;
 return;
}

/* @@ 0xFFF44E47 sub_FFF44E47 | 57B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF44E47(byte param_1)
{
 if (((DAT_0000dc65 & 1) != 0) != (bool)param_1) {
  if ((param_1 & 1) == 0) {
   DAT_0000dc65 = DAT_0000dc65 & 0xfe;
  }
  else {
   DAT_0000dc65 = DAT_0000dc65 | 1;
  }
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  sub_FFF45FF2();
  if (param_1 != 0) {
   sub_FFF46395();
   return;
  }
  DAT_0000da3b._1_1_ = 0;
 }
 return;
}

/* @@ 0xFFF44E80 sub_FFF44E80 | 33B | ghidra | callers(0):  */
void sub_FFF44E80(byte param_1)
{
 if (((DAT_0000dc66 & 0x80) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0x7f;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 0x80;
  }
 }
 return;
}

/* @@ 0xFFF44EA1 sub_FFF44EA1 | 48B | ghidra | callers(0):  */
void sub_FFF44EA1(uint param_1)
{
 if ((uint)((DAT_0000dc66 & 0x40) != 0) == (param_1 & 0xff)) {
  return;
 }
 DAT_0000dc61 = DAT_0000dc61 | 0x40;
 if ((param_1 & 1) == 0) {
  DAT_0000dc66 = DAT_0000dc66 & 0xbf;
 }
 else {
  DAT_0000dc66 = DAT_0000dc66 | 0x40;
 }
 sub_FFF45E76(param_1 & 0xff);
 return;
}

/* @@ 0xFFF44EC5 sub_FFF44EC5 | 33B | ghidra | callers(0):  */
void sub_FFF44EC5(byte param_1)
{
 if (((DAT_0000dc66 & 0x20) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0xdf;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 0x20;
  }
 }
 return;
}

/* @@ 0xFFF44EE6 sub_FFF44EE6 | 33B | ghidra | callers(0):  */
void sub_FFF44EE6(byte param_1)
{
 if (((DAT_0000dc66 & 0x10) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0xef;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 0x10;
  }
 }
 return;
}

/* @@ 0xFFF44F07 sub_FFF44F07 | 33B | ghidra | callers(0):  */
void sub_FFF44F07(byte param_1)
{
 if (((DAT_0000dc66 & 8) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0xf7;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 8;
  }
 }
 return;
}

/* @@ 0xFFF44F28 sub_FFF44F28 | 33B | ghidra | callers(0):  */
void sub_FFF44F28(byte param_1)
{
 if (((DAT_0000dc66 & 4) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0xfb;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 4;
  }
 }
 return;
}

/* @@ 0xFFF44F49 sub_FFF44F49 | 33B | ghidra | callers(0):  */
void sub_FFF44F49(byte param_1)
{
 if (((DAT_0000dc66 & 2) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0xfd;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 2;
  }
 }
 return;
}

/* @@ 0xFFF44F6A sub_FFF44F6A | 33B | ghidra | callers(0):  */
void sub_FFF44F6A(byte param_1)
{
 if (((DAT_0000dc66 & 1) != 0) != (bool)param_1) {
  DAT_0000dc61 = DAT_0000dc61 | 0x40;
  if ((param_1 & 1) == 0) {
   DAT_0000dc66 = DAT_0000dc66 & 0xfe;
  }
  else {
   DAT_0000dc66 = DAT_0000dc66 | 1;
  }
 }
 return;
}

/* @@ 0xFFF44F8B sub_FFF44F8B | 23B | ghidra | callers(1): sub_FFF43BC7 */
void sub_FFF44F8B(char param_1)
{
 if (param_1 != DAT_0000dc67) {
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
  DAT_0000dc67 = param_1;
 }
 return;
}

/* @@ 0xFFF44FA2 sub_FFF44FA2 | 24B | ghidra | callers(1): sub_FFF43BC7 */
void sub_FFF44FA2(char param_1)
{
 if (param_1 != DAT_0000dc68) {
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
  DAT_0000dc68 = param_1;
 }
 return;
}

/* @@ 0xFFF44FBA sub_FFF44FBA | 24B | ghidra | callers(0):  */
void sub_FFF44FBA(char param_1)
{
 if (param_1 != DAT_0000dc69) {
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
  DAT_0000dc69 = param_1;
 }
 return;
}

/* @@ 0xFFF44FD2 sub_FFF44FD2 | 45B | ghidra | callers(1): sub_FFF43BC1 */
void sub_FFF44FD2(char *param_1)
{
 int iVar1;
 char *pcVar2;
 iVar1 = sub_FFF7B5FB(&DAT_0000dc6a,param_1,8);
 if (iVar1 != 0) {
  pcVar2 = &DAT_0000dc6a;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
 }
 return;
}

/* @@ 0xFFF44FFF sub_FFF44FFF | 45B | ghidra | callers(1): sub_FFF43BC1 */
void sub_FFF44FFF(char *param_1)
{
 int iVar1;
 char *pcVar2;
 iVar1 = sub_FFF7B5FB(&DAT_0000dc72,param_1,8);
 if (iVar1 != 0) {
  pcVar2 = &DAT_0000dc72;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
 }
 return;
}

/* @@ 0xFFF4502C sub_FFF4502C | 45B | ghidra | callers(1): sub_FFF43BC1 */
void sub_FFF4502C(char *param_1)
{
 int iVar1;
 char *pcVar2;
 iVar1 = sub_FFF7B5FB(&DAT_0000dc7a,param_1,8);
 if (iVar1 != 0) {
  pcVar2 = &DAT_0000dc7a;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
 }
 return;
}

/* @@ 0xFFF45059 sub_FFF45059 | 45B | ghidra | callers(1): sub_FFF43BC1 */
void sub_FFF45059(char *param_1)
{
 int iVar1;
 char *pcVar2;
 iVar1 = sub_FFF7B5FB(&DAT_0000dc82,param_1,0xc);
 if (iVar1 != 0) {
  pcVar2 = &DAT_0000dc82;
  for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
  DAT_0000dc61 = DAT_0000dc61 | 0x20;
 }
 return;
}

/* @@ 0xFFF45086 sub_FFF45086 | 23B | ghidra | callers(0):  */
void sub_FFF45086(char param_1)
{
 if (param_1 != DAT_0000dc8e) {
  DAT_0000dc61 = DAT_0000dc61 | 0x10;
  DAT_0000dc8e = param_1;
 }
 return;
}

/* @@ 0xFFF4509D sub_FFF4509D | 17B | ghidra | callers(1): sub_FFF463A8 */
void sub_FFF4509D(undefined1 param_1)
{
 DAT_0000dc8f = param_1;
 DAT_0000dc61 = DAT_0000dc61 | 8;
 return;
}

/* @@ 0xFFF450AE sub_FFF450AE | 21B | ghidra | callers(1): sub_FFF463A8 */
void sub_FFF450AE(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dc90;
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 DAT_0000dc61 = DAT_0000dc61 | 8;
 return;
}

/* @@ 0xFFF450C3 sub_FFF450C3 | 24B | ghidra | callers(0):  */
void sub_FFF450C3(short param_1)
{
 if (param_1 != DAT_000037de) {
  DAT_0000dc61 = DAT_0000dc61 | 4;
  DAT_000037de = param_1;
 }
 return;
}

/* @@ 0xFFF450DB sub_FFF450DB | 14B | ghidra | callers(1): sub_FFF463A8 */
bool sub_FFF450DB(void)
{
 return (DAT_0000dc61 & 8) != 0;
}

/* @@ 0xFFF450E9 sub_FFF450E9 | 21B | ghidra | callers(0):  */
void sub_FFF450E9(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dc95;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 DAT_0000dc61 = DAT_0000dc61 | 1;
 return;
}

/* @@ 0xFFF450FE sub_FFF450FE | 14B | ghidra | callers(0):  */
bool sub_FFF450FE(void)
{
 return (DAT_0000dc61 & 1) != 0;
}

/* @@ 0xFFF4510C sub_FFF4510C | 33B | ghidra | callers(0):  */
void sub_FFF4510C(uint param_1)
{
 if ((&DAT_fff9ccad)[param_1 & 0xff] != DAT_0000dc9b._0_1_) {
  DAT_0000dc62 = DAT_0000dc62 | 0x80;
  DAT_0000dc9b._0_1_ = (&DAT_fff9ccad)[param_1 & 0xff];
 }
 return;
}

/* @@ 0xFFF4512D sub_FFF4512D | 34B | ghidra | callers(0):  */
void sub_FFF4512D(uint param_1)
{
 if ((&DAT_fff9ccad)[param_1 & 0xff] != (char)DAT_0000dc9b) {
  DAT_0000dc62 = DAT_0000dc62 | 0x80;
  DAT_0000dc9b._1_1_ = (&DAT_fff9ccad)[param_1 & 0xff];
 }
 return;
}

/* @@ 0xFFF4514F sub_FFF4514F | 33B | ghidra | callers(0):  */
void sub_FFF4514F(uint param_1)
{
 if ((&DAT_fff9ccb7)[param_1 & 0xff] != DAT_0000dc9d._0_1_) {
  DAT_0000dc62 = DAT_0000dc62 | 0x40;
  DAT_0000dc9d._0_1_ = (&DAT_fff9ccb7)[param_1 & 0xff];
 }
 return;
}

/* @@ 0xFFF45170 sub_FFF45170 | 34B | ghidra | callers(0):  */
void sub_FFF45170(uint param_1)
{
 if ((&DAT_fff9ccb7)[param_1 & 0xff] != (char)DAT_0000dc9d) {
  DAT_0000dc62 = DAT_0000dc62 | 0x40;
  DAT_0000dc9d._1_1_ = (&DAT_fff9ccb7)[param_1 & 0xff];
 }
 return;
}

/* @@ 0xFFF45192 sub_FFF45192 | 43B | ghidra | callers(0):  */
void sub_FFF45192(uint param_1)
{
 if ((DAT_0000dc9f._0_1_ & 0xf) >> 2 != (param_1 & 0xff)) {
  DAT_0000dc9f._0_1_ = DAT_0000dc9f._0_1_ & 0xf3 | (byte)((param_1 & 3) << 2);
  DAT_0000dc62 = DAT_0000dc62 | 0x20;
 }
 return;
}

/* @@ 0xFFF451BD sub_FFF451BD | 38B | ghidra | callers(0):  */
void sub_FFF451BD(byte param_1)
{
 if ((DAT_0000dc9f._0_1_ & 3) != param_1) {
  DAT_0000dc9f._0_1_ = DAT_0000dc9f._0_1_ & 0xfc | param_1 & 3;
  DAT_0000dc62 = DAT_0000dc62 | 0x20;
 }
 return;
}

/* @@ 0xFFF451E3 sub_FFF451E3 | 34B | ghidra | callers(0):  */
void sub_FFF451E3(byte param_1)
{
 if ((((byte)DAT_0000dc9f & 0x20) != 0) != (bool)param_1) {
  DAT_0000dc62 = DAT_0000dc62 | 0x20;
  if ((param_1 & 1) == 0) {
   DAT_0000dc9f._1_1_ = (byte)DAT_0000dc9f & 0xdf;
  }
  else {
   DAT_0000dc9f._1_1_ = (byte)DAT_0000dc9f | 0x20;
  }
 }
 return;
}

/* @@ 0xFFF45205 sub_FFF45205 | 34B | ghidra | callers(0):  */
void sub_FFF45205(byte param_1)
{
 if ((((byte)DAT_0000dc9f & 0x10) != 0) != (bool)param_1) {
  DAT_0000dc62 = DAT_0000dc62 | 0x20;
  if ((param_1 & 1) == 0) {
   DAT_0000dc9f._1_1_ = (byte)DAT_0000dc9f & 0xef;
  }
  else {
   DAT_0000dc9f._1_1_ = (byte)DAT_0000dc9f | 0x10;
  }
 }
 return;
}

/* @@ 0xFFF45227 sub_FFF45227 | 43B | ghidra | callers(0):  */
void sub_FFF45227(uint param_1)
{
 if (((byte)DAT_0000dc9f & 0xf) >> 2 != (param_1 & 0xff)) {
  DAT_0000dc9f._1_1_ = (byte)DAT_0000dc9f & 0xf3 | (byte)((param_1 & 3) << 2);
  DAT_0000dc62 = DAT_0000dc62 | 0x20;
 }
 return;
}

/* @@ 0xFFF45252 sub_FFF45252 | 38B | ghidra | callers(0):  */
void sub_FFF45252(byte param_1)
{
 if (((byte)DAT_0000dc9f & 3) != param_1) {
  DAT_0000dc9f._1_1_ = (byte)DAT_0000dc9f & 0xfc | param_1 & 3;
  DAT_0000dc62 = DAT_0000dc62 | 0x20;
 }
 return;
}

/* @@ 0xFFF45278 sub_FFF45278 | 25B | ghidra | callers(0):  */
void sub_FFF45278(short param_1)
{
 if (param_1 != _DAT_000037e0) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  _DAT_000037e0 = param_1;
 }
 return;
}

/* @@ 0xFFF45291 sub_FFF45291 | 26B | ghidra | callers(0):  */
void sub_FFF45291(short param_1)
{
 if (param_1 != _DAT_000037e2) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  _DAT_000037e2 = param_1;
 }
 return;
}

/* @@ 0xFFF452AB sub_FFF452AB | 26B | ghidra | callers(0):  */
void sub_FFF452AB(short param_1)
{
 if (param_1 != DAT_000037e4) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  DAT_000037e4 = param_1;
 }
 return;
}

/* @@ 0xFFF452C5 sub_FFF452C5 | 26B | ghidra | callers(0):  */
void sub_FFF452C5(short param_1)
{
 if (param_1 != _DAT_000037e6) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  _DAT_000037e6 = param_1;
 }
 return;
}

/* @@ 0xFFF452DF sub_FFF452DF | 26B | ghidra | callers(0):  */
void sub_FFF452DF(short param_1)
{
 if (param_1 != DAT_000037e8) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  DAT_000037e8 = param_1;
 }
 return;
}

/* @@ 0xFFF452F9 sub_FFF452F9 | 26B | ghidra | callers(0):  */
void sub_FFF452F9(short param_1)
{
 if (param_1 != _DAT_000037ea) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  _DAT_000037ea = param_1;
 }
 return;
}

/* @@ 0xFFF45313 sub_FFF45313 | 26B | ghidra | callers(0):  */
void sub_FFF45313(short param_1)
{
 if (param_1 != DAT_000037ec) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  DAT_000037ec = param_1;
 }
 return;
}

/* @@ 0xFFF4532D sub_FFF4532D | 26B | ghidra | callers(0):  */
void sub_FFF4532D(short param_1)
{
 if (param_1 != _DAT_000037ee) {
  DAT_0000dc62 = DAT_0000dc62 | 2;
  _DAT_000037ee = param_1;
 }
 return;
}

/* @@ 0xFFF45347 sub_FFF45347 | 25B | ghidra | callers(0):  */
void sub_FFF45347(short param_1)
{
 if (param_1 != _DAT_000037f0) {
  DAT_0000dc62 = DAT_0000dc62 | 1;
  _DAT_000037f0 = param_1;
 }
 return;
}

/* @@ 0xFFF45360 sub_FFF45360 | 26B | ghidra | callers(0):  */
void sub_FFF45360(short param_1)
{
 if (param_1 != _DAT_000037f2) {
  DAT_0000dc62 = DAT_0000dc62 | 1;
  _DAT_000037f2 = param_1;
 }
 return;
}

/* @@ 0xFFF4537A sub_FFF4537A | 26B | ghidra | callers(0):  */
void sub_FFF4537A(short param_1)
{
 if (param_1 != DAT_000037f4) {
  DAT_0000dc62 = DAT_0000dc62 | 1;
  DAT_000037f4 = param_1;
 }
 return;
}

/* @@ 0xFFF45394 sub_FFF45394 | 26B | ghidra | callers(0):  */
void sub_FFF45394(short param_1)
{
 if (param_1 != _DAT_000037f6) {
  DAT_0000dc62 = DAT_0000dc62 | 1;
  _DAT_000037f6 = param_1;
 }
 return;
}

/* @@ 0xFFF453AE sub_FFF453AE | 26B | ghidra | callers(0):  */
void sub_FFF453AE(short param_1)
{
 if (param_1 != DAT_000037f8) {
  DAT_0000dc62 = DAT_0000dc62 | 1;
  DAT_000037f8 = param_1;
 }
 return;
}

/* @@ 0xFFF453C8 sub_FFF453C8 | 24B | ghidra | callers(1): sub_FFF4ED9B */
void sub_FFF453C8(char param_1)
{
 if (param_1 != DAT_0000dcb4._0_1_) {
  DAT_0000dc63 = DAT_0000dc63 | 0x80;
  DAT_0000dcb4._0_1_ = param_1;
 }
 return;
}

/* @@ 0xFFF453E0 sub_FFF453E0 | 25B | ghidra | callers(2): sub_FFF4E675, sub_FFF4E683 */
void sub_FFF453E0(char param_1)
{
 if (param_1 != (char)DAT_0000dcb4) {
  DAT_0000dc63 = DAT_0000dc63 | 0x80;
  DAT_0000dcb4._1_1_ = param_1;
 }
 return;
}

/* @@ 0xFFF453F9 sub_FFF453F9 | 24B | ghidra | callers(0):  */
void sub_FFF453F9(char param_1)
{
 if (param_1 != DAT_0000dcb6) {
  DAT_0000dc63 = DAT_0000dc63 | 0x40;
  DAT_0000dcb6 = param_1;
 }
 return;
}

/* @@ 0xFFF45411 sub_FFF45411 | 7B | ghidra | callers(3): sub_FFF05DDC, sub_FFF0667A, sub_FFF32C92 */
undefined1 * sub_FFF45411(void)
{
 return &DAT_0000dbd4;
}

/* @@ 0xFFF45418 sub_FFF45418 | 7B | ghidra | callers(1): sub_FFF283D4 */
undefined * sub_FFF45418(void)
{
 return &DAT_0000dbd8;
}

/* @@ 0xFFF4541F sub_FFF4541F | 7B | ghidra | callers(0):  */
undefined * sub_FFF4541F(void)
{
 return &DAT_0000dbdc;
}

/* @@ 0xFFF45426 sub_FFF45426 | 14B | ghidra | callers(0):  */
bool sub_FFF45426(void)
{
 return (DAT_0000dbe0 & 0x40) != 0;
}

/* @@ 0xFFF45434 sub_FFF45434 | 21B | ghidra | callers(1): sub_FFF24B9F */
bool sub_FFF45434(void)
{
 return (DAT_0000dbe0 & 2) != 0 && (DAT_0000dbe0 & 0x20) != 0;
}

/* @@ 0xFFF45449 sub_FFF45449 | 14B | ghidra | callers(1): sub_FFF43DFA */
bool sub_FFF45449(void)
{
 return (DAT_0000dbe0 & 4) != 0;
}

/* @@ 0xFFF45457 sub_FFF45457 | 14B | ghidra | callers(4): sub_FFF43DFA, sub_FFF441E1, sub_FFF442C2, sub_FFF44799 */
bool sub_FFF45457(void)
{
 return (DAT_0000dbe0 & 2) != 0;
}

/* @@ 0xFFF45465 sub_FFF45465 | 12B | ghidra | callers(1): sub_FFF4490E */
void sub_FFF45465(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dbe0 = DAT_0000dbe0 & 0xfd;
 }
 else {
  DAT_0000dbe0 = DAT_0000dbe0 | 2;
 }
 return;
}

/* @@ 0xFFF45471 sub_FFF45471 | 14B | ghidra | callers(2): sub_FFF44688, sub_FFF50579 */
bool sub_FFF45471(void)
{
 return (DAT_0000dbe0 & 1) != 0;
}

/* @@ 0xFFF4547F sub_FFF4547F | 9B | ghidra | callers(1): sub_FFF4EDE1 */
void sub_FFF4547F(void)
{
 DAT_0000dbe0 = DAT_0000dbe0 & 0xfd;
 return;
}

/* @@ 0xFFF45488 sub_FFF45488 | 9B | ghidra | callers(0):  */
void sub_FFF45488(void)
{
 DAT_0000dbe0 = DAT_0000dbe0 & 0xfe;
 return;
}

/* @@ 0xFFF45491 sub_FFF45491 | 9B | ghidra | callers(1): sub_FFF43F71 */
undefined1 sub_FFF45491(void)
{
 return DAT_0000dbe2._0_1_;
}

/* @@ 0xFFF4549A sub_FFF4549A | 9B | ghidra | callers(0):  */
undefined1 sub_FFF4549A(void)
{
 return (undefined1)DAT_0000dbe2;
}

/* @@ 0xFFF454A3 sub_FFF454A3 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF454A3(void)
{
 return DAT_0000dbe4;
}

/* @@ 0xFFF454AC sub_FFF454AC | 11B | ghidra | callers(1): sub_FFF43FC3 */
void sub_FFF454AC(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dbe5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF454B7 sub_FFF454B7 | 11B | ghidra | callers(1): sub_FFF43FC3 */
void sub_FFF454B7(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dbed;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF454C2 sub_FFF454C2 | 11B | ghidra | callers(1): sub_FFF43FC3 */
void sub_FFF454C2(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dbf5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF454CD sub_FFF454CD | 11B | ghidra | callers(1): sub_FFF43FC3 */
void sub_FFF454CD(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dbfd;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF454D8 sub_FFF454D8 | 16B | ghidra | callers(0):  */
undefined2 sub_FFF454D8(void)
{
 return CONCAT11(DAT_0000dc09,DAT_0000dc0a);
}

/* @@ 0xFFF454E8 sub_FFF454E8 | 15B | ghidra | callers(4): sub_FFF43F71, sub_FFF43FC3, sub_FFF44187, sub_FFF4604C */
bool sub_FFF454E8(void)
{
 return (DAT_0000dc0b & 0x10) != 0;
}

/* @@ 0xFFF454F7 sub_FFF454F7 | 15B | ghidra | callers(2): sub_FFF43F71, sub_FFF44187 */
bool sub_FFF454F7(void)
{
 return (DAT_0000dc0b & 8) != 0;
}

/* @@ 0xFFF45506 sub_FFF45506 | 9B | ghidra | callers(2): sub_FFF44226, sub_FFF44799 */
undefined1 sub_FFF45506(void)
{
 return DAT_0000dc0c;
}

/* @@ 0xFFF4550F sub_FFF4550F | 10B | ghidra | callers(1): sub_FFF43DFA */
void sub_FFF4550F(void)
{
 DAT_0000dc0c = 0xff;
 return;
}

/* @@ 0xFFF45519 sub_FFF45519 | 9B | ghidra | callers(1): sub_FFF4490E */
void sub_FFF45519(undefined1 param_1)
{
 DAT_0000dc0c = param_1;
 return;
}

/* @@ 0xFFF45522 sub_FFF45522 | 11B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF45522(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000dc0d;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF4552D sub_FFF4552D | 9B | ghidra | callers(1): sub_FFF26196 */
undefined2 sub_FFF4552D(void)
{
 return DAT_000037da;
}

/* @@ 0xFFF45536 sub_FFF45536 | 9B | ghidra | callers(0):  */
undefined2 sub_FFF45536(void)
{
 return DAT_000037dc;
}

/* @@ 0xFFF4553F sub_FFF4553F | 27B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF4553F(void)
{
 byte bVar1;
 bVar1 = DAT_0008c009;
 DAT_0008c009 = bVar1 & 0xf7;
 DAT_0000dbcf = 0;
 DAT_000037d8 = 0;
 return;
}

/* @@ 0xFFF4555A sub_FFF4555A | 126B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF4555A(void)
{
 byte bVar1;
 bVar1 = DAT_00087209;
 DAT_00087209 = bVar1 & 0xbf;
 bVar1 = DAT_0008c30e;
 DAT_0008c30e = bVar1 & 0xfe;
 bVar1 = DAT_0008732e;
 DAT_0008732e = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008c32e;
 DAT_0008c32e = bVar1 & 0xf3 | 8;
 bVar1 = DAT_0008c067;
 DAT_0008c067 = bVar1 | 0x40;
 do {
  bVar1 = DAT_0008c067;
 } while ((bVar1 & 0x40) == 0);
 bVar1 = DAT_0008704e;
 DAT_0008704e = bVar1 & 0xfe;
 bVar1 = DAT_0008c30e;
 DAT_0008c30e = bVar1 | 1;
 bVar1 = DAT_00087209;
 DAT_00087209 = bVar1 | 0x40;
 DAT_000881c0 = 9;
 DAT_000881c1 = 0;
 DAT_000881c2 = 0;
 DAT_000881c4 = 0x41;
 DAT_000881c6 = 0;
 DAT_000881c8 = 0x266;
 bVar1 = DAT_00088171;
 DAT_00088171 = bVar1 & 0xef;
 bVar1 = DAT_000870a1;
 DAT_000870a1 = bVar1 & 0xfe;
 bVar1 = DAT_00087360;
 DAT_00087360 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087214;
 DAT_00087214 = bVar1 | 2;
 bVar1 = DAT_000881c4;
 DAT_000881c4 = bVar1 | 1;
 return;
}

/* @@ 0xFFF455D8 sub_FFF455D8 | 8B | ghidra | callers(0):  */
void sub_FFF455D8(void)
{
 byte bVar1;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 | 0x10;
 return;
}

/* @@ 0xFFF455E0 sub_FFF455E0 | 8B | ghidra | callers(1): isr_vec_161 */
void sub_FFF455E0(void)
{
 byte bVar1;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 & 0xef;
 return;
}

/* @@ 0xFFF455E8 isr_vec_078 | 19B | ghidra | callers(1): ? */
void isr_vec_078(void)
{
 byte bVar1;
 bVar1 = DAT_0008704e;
 DAT_0008704e = bVar1 & 0xfe;
 DAT_000037d5 = 1;
 return;
}

/* @@ 0xFFF455FB sub_FFF455FB | 120B | ghidra | callers(1): isr_vec_161 */
undefined4 sub_FFF455FB(void)
{
 uint3 uVar1;
 undefined4 uVar2;
 uVar1 = CONCAT21(DAT_000037d2,DAT_00003778) & 0xffff;
 uVar2 = 1;
 if ((((((uVar1 == 0xe00) || (uVar1 == 0x402)) || (uVar1 == 0x2c04)) ||
   (((uVar1 == 0x306 || (uVar1 == 0x808)) ||
    ((uVar1 == 0x409 || ((uVar1 == 0x40b || (uVar1 == 0x813)))))))) || (uVar1 == 0xe23)) ||
  ((((uVar1 == 0x3c0 || (uVar1 == 0x2c1)) || (uVar1 == 0x7cc)) || (uVar1 == 0x2ce)))) {
  uVar2 = 0;
 }
 if (((DAT_00003778 == 'Q') && (2 < DAT_000037d2)) && (DAT_000037d2 < 0xb)) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF45673 isr_vec_161 | 237B | ghidra | callers(1): ? */
void isr_vec_161(void)
{
 byte bVar1;
 short sVar2;
 byte bVar4;
 int iVar3;
 uint uVar5;
 bVar4 = sub_FFF01F95((uint)DAT_000037d7);
 sVar2 = DAT_000881c6;
 DAT_000881c8 = sVar2 + 0x22c;
 bVar1 = DAT_000870a1;
 DAT_000870a1 = bVar1 & 0xfe;
 bVar1 = DAT_0008c027;
 DAT_0008c027 = bVar1 | 8;
 if (DAT_000037d4 == '\0') {
  uVar5 = (uint)DAT_00003776;
  if (uVar5 == 0) {
   if (bVar4 == 0xff) goto LAB_fff4571a;
   DAT_000037d5 = 0;
   if ((bVar4 != 0) && (bVar4 < 0x31)) {
    DAT_00003776 = 0xff;
    DAT_000037d2 = (ushort)bVar4;
    goto LAB_fff4571a;
   }
  }
  else {
   if (uVar5 == 0xff) {
    uVar5 = 0;
LAB_fff456dd:
    (&DAT_00003778)[uVar5] = bVar4;
   }
   else if (uVar5 < 0x2d) goto LAB_fff456dd;
   DAT_00003776 = (short)uVar5 + 1;
   if (DAT_00003776 != DAT_000037d2) goto LAB_fff4571a;
   if (bVar4 == 0xff) {
    iVar3 = sub_FFF455FB();
    if (iVar3 == 0) {
     sub_FFF45760();
    }
    goto LAB_fff45717;
   }
  }
  DAT_000037d4 = '\x01';
 }
 else {
  if (bVar4 != 0xff) goto LAB_fff4571a;
  DAT_000037d4 = '\0';
LAB_fff45717:
  DAT_00003776 = 0;
 }
LAB_fff4571a:
 if (((DAT_00003774 == 0) && (DAT_000037d4 == '\0')) && (DAT_00003776 == 0)) {
  DAT_000037d6 = 0;
  sub_FFF455E0();
  return;
 }
 bVar1 = DAT_0008c027;
 DAT_0008c027 = bVar1 & 0xf7;
 DAT_000037d7 = 0xff;
 if (DAT_00003774 != 0) {
  DAT_00003774 = DAT_00003774 + -1;
  DAT_000037d7 = *(undefined1 *)((int)&DAT_0000dc2d + (uint)DAT_00003772);
  DAT_00003772 = DAT_00003772 + 1;
 }
 return;
}

/* @@ 0xFFF45760 sub_FFF45760 | 28B | ghidra | callers(1): isr_vec_161 */
void sub_FFF45760(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_000037a5;
 puVar2 = &DAT_00003778;
 for (iVar3 = 0x2d; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_000037d8 = 1;
 return;
}

/* @@ 0xFFF4577C sub_FFF4577C | 322B | ghidra | callers(4): sub_FFF1B771, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF4577C(void)
{
 ushort uVar1;
 undefined1 *puVar2;
 undefined2 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 uVar1 = _DAT_0000dbe0;
 puVar4 = &DAT_00003779;
 if (DAT_000037d8 != '\0') {
  if (DAT_000037a5 == '\0') {
   DAT_0000dbcf = 1;
   puVar2 = &DAT_0000dbd4;
   for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar2 = *puVar4;
    puVar2 = puVar2 + 1;
    puVar4 = puVar4 + 1;
   }
  }
  else {
   DAT_0000dbe0 = (byte)(_DAT_00003779 >> 8);
   if (DAT_000037a5 == '\x02') {
    _DAT_0000dbe0 = _DAT_00003779;
    if ((_DAT_00003779 & 0x100) == 0) {
     DAT_0000dc0b = DAT_0000dc0b & 0xfe;
    }
    else {
     DAT_0000dc0b = DAT_0000dc0b | 1;
    }
    if ((_DAT_00003779 & 0x200) == 0) {
     DAT_0000dc0b = DAT_0000dc0b & 0xfd;
    }
    else {
     DAT_0000dc0b = DAT_0000dc0b | 2;
    }
    if ((_DAT_00003779 & 0x400) == 0) {
     DAT_0000dc0b = DAT_0000dc0b & 0xfb;
    }
    else {
     DAT_0000dc0b = DAT_0000dc0b | 4;
    }
    DAT_0000dbd0 = DAT_0000dbd0 | 0x90;
   }
   else {
    _DAT_0000dbe0 = uVar1;
    if (DAT_000037a5 == '\x04') {
     puVar3 = &DAT_0000dbe2;
     for (iVar5 = 0x2a; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar3 = *puVar4;
      puVar3 = (undefined2 *)((int)puVar3 + 1);
      puVar4 = puVar4 + 1;
     }
     if ((DAT_0000dc0b & 1) == 0) {
      _DAT_0000dbe0 = _DAT_0000dbe0 & 0xfeff;
     }
     else {
      _DAT_0000dbe0 = _DAT_0000dbe0 | 0x100;
     }
     if ((DAT_0000dc0b & 2) == 0) {
      _DAT_0000dbe0 = _DAT_0000dbe0 & 0xfdff;
     }
     else {
      _DAT_0000dbe0 = _DAT_0000dbe0 | 0x200;
     }
     if ((DAT_0000dc0b & 4) == 0) {
      _DAT_0000dbe0 = _DAT_0000dbe0 & 0xfbff;
     }
     else {
      _DAT_0000dbe0 = _DAT_0000dbe0 | 0x400;
     }
     DAT_0000dbd0 = DAT_0000dbd0 | 0xf0;
    }
    else if (DAT_000037a5 == '\x06') {
     DAT_0000dc0c = DAT_0000dbe0;
     DAT_0000dbd0 = DAT_0000dbd0 | 8;
    }
    else if (DAT_000037a5 == '\b') {
     puVar2 = &DAT_0000dc0d;
     for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
     DAT_0000dbcd = DAT_0000dbcd | 8;
    }
    else if (DAT_000037a5 == '\t') {
     DAT_000037da = _DAT_00003779;
     DAT_0000dbd0 = DAT_0000dbd0 | 4;
    }
    else if (DAT_000037a5 == '\v') {
     DAT_000037dc = (ushort)DAT_0000dbe0;
     DAT_0000dbd0 = DAT_0000dbd0 | 2;
    }
    else if (DAT_000037a5 == '\x13') {
     puVar2 = &DAT_0000dc13;
     for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
    }
    else if (DAT_000037a5 == '#') {
     puVar2 = &DAT_0000dc19;
     for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
    }
    else if (DAT_000037a5 == 'Q') {
     puVar2 = &DAT_0000dc25;
     for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
    }
   }
  }
  DAT_000037d8 = '\0';
 }
 return;
}

/* @@ 0xFFF458BE sub_FFF458BE | 237B | ghidra | callers(4): sub_FFF1B771, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF458BE(void)
{
 byte bVar1;
 bool bVar2;
 uint uVar3;
 uVar3 = 0;
 if (DAT_000037d6 != '\0') {
  return;
 }
 if (((DAT_0000dc60 & 0x40) == 0) && (DAT_000037d8 == '\0')) {
  bVar2 = sub_FFF459AB();
  bVar1 = DAT_0000dc5f;
  if (bVar2) goto LAB_fff459a5;
  if (DAT_0000dbcf != '\0') {
   if ((DAT_0000dc61 == '\0') && (DAT_0000dc62 == '\0')) {
LAB_fff45993:
    DAT_0000dc60 = DAT_0000dc60 | 0x20;
   }
   else {
    do {
     switch(DAT_0000dc5f) {
     case 1:
      bVar2 = sub_FFF459DE();
      uVar3 = (uint)bVar2;
      break;
     case 2:
      uVar3 = sub_FFF45A15();
      break;
     case 3:
      bVar2 = sub_FFF45A55();
      uVar3 = (uint)bVar2;
      break;
     case 4:
      uVar3 = sub_FFF45A88();
      break;
     case 5:
      bVar2 = sub_FFF45AC5();
      uVar3 = (uint)bVar2;
      break;
     case 6:
      bVar2 = sub_FFF45AFE();
      uVar3 = (uint)bVar2;
      break;
     case 7:
      bVar2 = sub_FFF45B33();
      uVar3 = (uint)bVar2;
      break;
     case 8:
      bVar2 = sub_FFF45B68();
      uVar3 = (uint)bVar2;
      break;
     case 9:
      bVar2 = sub_FFF45B9D();
      uVar3 = (uint)bVar2;
      break;
     case 10:
      uVar3 = sub_FFF45BD2();
      break;
     case 0xb:
      uVar3 = sub_FFF45C11();
      break;
     case 0xc:
      uVar3 = sub_FFF45C50();
      break;
     case 0xd:
      uVar3 = sub_FFF45C91();
      break;
     case 0xe:
      bVar2 = sub_FFF45CD0();
      uVar3 = (uint)bVar2;
      break;
     case 0xf:
      bVar2 = sub_FFF45D05();
      uVar3 = (uint)bVar2;
      break;
     default:
      DAT_0000dc5f = 0;
     }
     DAT_0000dc5f = DAT_0000dc5f + 1;
     if (0xf < DAT_0000dc5f) {
      DAT_0000dc5f = 0;
     }
     if (bVar1 == DAT_0000dc5f) goto LAB_fff45993;
    } while (uVar3 == 0);
    DAT_0000dc60 = DAT_0000dc60 & 0xdf;
   }
  }
 }
 if ((uVar3 == 0) && (DAT_000037d5 == '\0')) {
  return;
 }
LAB_fff459a5:
 sub_FFF45D3A();
 return;
}

/* @@ 0xFFF459AB sub_FFF459AB | 51B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF459AB(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc61 & 0x80) != 0;
 if (bVar1) {
  DAT_0000dc61 = DAT_0000dc61 & 0x7f;
  DAT_0000dc2d = 0x300;
  DAT_0000dc2f = DAT_0000dc64;
  DAT_0000dc30 = 0xff;
  DAT_00003774 = DAT_00003774 + 4;
 }
 return bVar1;
}

/* @@ 0xFFF459DE sub_FFF459DE | 55B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF459DE(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc61 & 0x40) != 0;
 if (bVar1) {
  DAT_0000dc61 = DAT_0000dc61 & 0xbf;
  DAT_0000dc2d = 0x401;
  _DAT_0000dc2f = _DAT_0000dc65;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
  _DAT_0000dc65 = _DAT_0000dc65 & 63999;
 }
 return bVar1;
}

/* @@ 0xFFF45A15 sub_FFF45A15 | 64B | ghidra | callers(1): sub_FFF458BE */
undefined4 sub_FFF45A15(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((DAT_0000dc61 & 0x20) != 0) {
  DAT_0000dc61 = DAT_0000dc61 & 0xdf;
  DAT_0000dc2d = 0x2903;
  puVar2 = &DAT_0000dc2f;
  puVar3 = &DAT_0000dc67;
  for (iVar4 = 0x27; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000dc56 = 0xff;
  uVar1 = 1;
  DAT_00003774 = DAT_00003774 + 0x2a;
 }
 return uVar1;
}

/* @@ 0xFFF45A55 sub_FFF45A55 | 51B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45A55(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc61 & 0x10) != 0;
 if (bVar1) {
  DAT_0000dc61 = DAT_0000dc61 & 0xef;
  DAT_0000dc2d = 0x305;
  DAT_0000dc2f = DAT_0000dc8e;
  DAT_0000dc30 = 0xff;
  DAT_00003774 = DAT_00003774 + 4;
 }
 return bVar1;
}

/* @@ 0xFFF45A88 sub_FFF45A88 | 61B | ghidra | callers(1): sub_FFF458BE */
undefined4 sub_FFF45A88(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((DAT_0000dc61 & 8) != 0) {
  DAT_0000dc61 = DAT_0000dc61 & 0xf7;
  DAT_0000dc2d = 0x807;
  puVar2 = &DAT_0000dc2f;
  puVar3 = &DAT_0000dc8f;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000dc35 = 0xff;
  uVar1 = 1;
  DAT_00003774 = DAT_00003774 + 9;
 }
 return uVar1;
}

/* @@ 0xFFF45AC5 sub_FFF45AC5 | 57B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45AC5(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc61 & 4) != 0;
 if (bVar1) {
  DAT_0000dc61 = DAT_0000dc61 & 0xfb;
  DAT_0000dc2d = 0x40a;
  DAT_0000dc2f = (undefined1)((ushort)DAT_000037de >> 8);
  DAT_0000dc30 = (undefined1)DAT_000037de;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
 }
 return bVar1;
}

/* @@ 0xFFF45AFE sub_FFF45AFE | 53B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45AFE(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc62 & 0x80) != 0;
 if (bVar1) {
  DAT_0000dc62 = DAT_0000dc62 & 0x7f;
  DAT_0000dc2d = 0x414;
  _DAT_0000dc2f = DAT_0000dc9b;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
 }
 return bVar1;
}

/* @@ 0xFFF45B33 sub_FFF45B33 | 53B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45B33(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc62 & 0x40) != 0;
 if (bVar1) {
  DAT_0000dc62 = DAT_0000dc62 & 0xbf;
  DAT_0000dc2d = 0x415;
  _DAT_0000dc2f = DAT_0000dc9d;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
 }
 return bVar1;
}

/* @@ 0xFFF45B68 sub_FFF45B68 | 53B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45B68(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc62 & 0x20) != 0;
 if (bVar1) {
  DAT_0000dc62 = DAT_0000dc62 & 0xdf;
  DAT_0000dc2d = 0x416;
  _DAT_0000dc2f = DAT_0000dc9f;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
 }
 return bVar1;
}

/* @@ 0xFFF45B9D sub_FFF45B9D | 53B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45B9D(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc62 & 0x10) != 0;
 if (bVar1) {
  DAT_0000dc62 = DAT_0000dc62 & 0xef;
  DAT_0000dc2d = 0x420;
  _DAT_0000dc2f = DAT_0000dca1;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
 }
 return bVar1;
}

/* @@ 0xFFF45BD2 sub_FFF45BD2 | 63B | ghidra | callers(1): sub_FFF458BE */
undefined4 sub_FFF45BD2(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((DAT_0000dc62 & 8) != 0) {
  DAT_0000dc62 = DAT_0000dc62 & 0xf7;
  DAT_0000dc2d = 0x721;
  puVar2 = &DAT_0000dc2f;
  puVar3 = &DAT_0000dca3;
  for (iVar4 = 5; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000dc34 = 0xff;
  uVar1 = 1;
  DAT_00003774 = DAT_00003774 + 8;
 }
 return uVar1;
}

/* @@ 0xFFF45C11 sub_FFF45C11 | 63B | ghidra | callers(1): sub_FFF458BE */
undefined4 sub_FFF45C11(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((DAT_0000dc62 & 4) != 0) {
  DAT_0000dc62 = DAT_0000dc62 & 0xfb;
  DAT_0000dc2d = 0xe22;
  puVar2 = &DAT_0000dc2f;
  puVar3 = &DAT_0000dca8;
  for (iVar4 = 0xc; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000dc3b = 0xff;
  uVar1 = 1;
  DAT_00003774 = DAT_00003774 + 0xf;
 }
 return uVar1;
}

/* @@ 0xFFF45C50 sub_FFF45C50 | 65B | ghidra | callers(1): sub_FFF458BE */
undefined4 sub_FFF45C50(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((DAT_0000dc62 & 2) != 0) {
  DAT_0000dc62 = DAT_0000dc62 & 0xfd;
  DAT_0000dc2d = 0x1230;
  puVar2 = &DAT_0000dc2f;
  puVar3 = &DAT_000037e0;
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000dc3f = 0xff;
  uVar1 = 1;
  DAT_00003774 = DAT_00003774 + 0x13;
 }
 return uVar1;
}

/* @@ 0xFFF45C91 sub_FFF45C91 | 63B | ghidra | callers(1): sub_FFF458BE */
undefined4 sub_FFF45C91(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((DAT_0000dc62 & 1) != 0) {
  DAT_0000dc62 = DAT_0000dc62 & 0xfe;
  DAT_0000dc2d = 0xc31;
  puVar2 = &DAT_0000dc2f;
  puVar3 = &DAT_000037f0;
  for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000dc39 = 0xff;
  uVar1 = 1;
  DAT_00003774 = DAT_00003774 + 0xd;
 }
 return uVar1;
}

/* @@ 0xFFF45CD0 sub_FFF45CD0 | 53B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45CD0(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc63 & 0x80) != 0;
 if (bVar1) {
  DAT_0000dc63 = DAT_0000dc63 & 0x7f;
  DAT_0000dc2d = 0x440;
  _DAT_0000dc2f = DAT_0000dcb4;
  DAT_0000dc31 = 0xff;
  DAT_00003774 = DAT_00003774 + 5;
 }
 return bVar1;
}

/* @@ 0xFFF45D05 sub_FFF45D05 | 53B | ghidra | callers(1): sub_FFF458BE */
bool sub_FFF45D05(void)
{
 bool bVar1;
 bVar1 = (DAT_0000dc63 & 0x40) != 0;
 if (bVar1) {
  DAT_0000dc63 = DAT_0000dc63 & 0xbf;
  DAT_0000dc2d = 0x350;
  DAT_0000dc2f = DAT_0000dcb6;
  DAT_0000dc30 = 0xff;
  DAT_00003774 = DAT_00003774 + 4;
 }
 return bVar1;
}

/* @@ 0xFFF45D3A sub_FFF45D3A | 59B | ghidra | callers(3): sub_FFF458BE, sub_FFF45EE3, sub_FFF45F0B */
void sub_FFF45D3A(void)
{
 byte bVar1;
 bool bVar2;
 bVar1 = DAT_0008c027;
 DAT_0008c027 = bVar1 & 0xf7;
 DAT_000037d6 = 1;
 DAT_000037d7 = 0xff;
 bVar2 = DAT_00003774 != 0;
 if (bVar2) {
  DAT_00003774 = DAT_00003774 + -1;
  DAT_000037d7 = DAT_0000dc2d._0_1_;
 }
 DAT_00003772 = (ushort)bVar2;
 sub_FFF455D8();
 return;
}

/* @@ 0xFFF45D6D sub_FFF45D6D | 9B | ghidra | callers(1): sub_FFF1B771 */
undefined1 sub_FFF45D6D(void)
{
 return DAT_0000dbcf;
}

/* @@ 0xFFF45D76 sub_FFF45D76 | 14B | ghidra | callers(1): sub_FFF50579 */
bool sub_FFF45D76(void)
{
 return (DAT_0000dc65 & 1) != 0;
}

/* @@ 0xFFF45D84 sub_FFF45D84 | 24B | ghidra | callers(1): sub_FFF463A8 */
undefined4 sub_FFF45D84(void)
{
 if (((DAT_0000dc65 & 1) == 0) || ((DAT_0000dc61 & 0x40) != 0)) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF45D9C sub_FFF45D9C | 14B | ghidra | callers(1): sub_FFF43DFA */
bool sub_FFF45D9C(void)
{
 return (DAT_0000dbd0 & 0x80) != 0;
}

/* @@ 0xFFF45DAA sub_FFF45DAA | 9B | ghidra | callers(1): sub_FFF43DFA */
void sub_FFF45DAA(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0x7f;
 return;
}

/* @@ 0xFFF45DB3 sub_FFF45DB3 | 9B | ghidra | callers(1): sub_FFF4EDE1 */
void sub_FFF45DB3(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 | 0x80;
 return;
}

/* @@ 0xFFF45DBC sub_FFF45DBC | 14B | ghidra | callers(1): sub_FFF43F71 */
bool sub_FFF45DBC(void)
{
 return (DAT_0000dbd0 & 0x40) != 0;
}

/* @@ 0xFFF45DCA sub_FFF45DCA | 9B | ghidra | callers(2): sub_FFF43F71, sub_FFF43FC3 */
void sub_FFF45DCA(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0xbf;
 return;
}

/* @@ 0xFFF45DD3 sub_FFF45DD3 | 14B | ghidra | callers(1): sub_FFF44187 */
bool sub_FFF45DD3(void)
{
 return (DAT_0000dbd0 & 0x20) != 0;
}

/* @@ 0xFFF45DE1 sub_FFF45DE1 | 9B | ghidra | callers(2): sub_FFF43DFA, sub_FFF44187 */
void sub_FFF45DE1(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0xdf;
 return;
}

/* @@ 0xFFF45DEA sub_FFF45DEA | 14B | ghidra | callers(1): sub_FFF441E1 */
bool sub_FFF45DEA(void)
{
 return (DAT_0000dbd0 & 0x10) != 0;
}

/* @@ 0xFFF45DF8 sub_FFF45DF8 | 9B | ghidra | callers(1): sub_FFF441E1 */
void sub_FFF45DF8(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0xef;
 return;
}

/* @@ 0xFFF45E01 sub_FFF45E01 | 14B | ghidra | callers(1): sub_FFF44211 */
bool sub_FFF45E01(void)
{
 return (DAT_0000dbd0 & 8) != 0;
}

/* @@ 0xFFF45E0F sub_FFF45E0F | 9B | ghidra | callers(1): sub_FFF44211 */
void sub_FFF45E0F(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0xf7;
 return;
}

/* @@ 0xFFF45E18 sub_FFF45E18 | 14B | ghidra | callers(1): sub_FFF43DEA */
bool sub_FFF45E18(void)
{
 return (DAT_0000dbd0 & 4) != 0;
}

/* @@ 0xFFF45E26 sub_FFF45E26 | 9B | ghidra | callers(0):  */
void sub_FFF45E26(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0xfb;
 return;
}

/* @@ 0xFFF45E2F sub_FFF45E2F | 14B | ghidra | callers(0):  */
bool sub_FFF45E2F(void)
{
 return (DAT_0000dbd0 & 2) != 0;
}

/* @@ 0xFFF45E3D sub_FFF45E3D | 9B | ghidra | callers(0):  */
void sub_FFF45E3D(void)
{
 DAT_0000dbd0 = DAT_0000dbd0 & 0xfd;
 return;
}

/* @@ 0xFFF45E46 sub_FFF45E46 | 12B | ghidra | callers(0):  */
void sub_FFF45E46(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dc60 = DAT_0000dc60 & 0xef;
 }
 else {
  DAT_0000dc60 = DAT_0000dc60 | 0x10;
 }
 return;
}

/* @@ 0xFFF45E52 sub_FFF45E52 | 12B | ghidra | callers(0):  */
void sub_FFF45E52(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dc60 = DAT_0000dc60 & 0xf7;
 }
 else {
  DAT_0000dc60 = DAT_0000dc60 | 8;
 }
 return;
}

/* @@ 0xFFF45E5E sub_FFF45E5E | 12B | ghidra | callers(0):  */
void sub_FFF45E5E(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dc60 = DAT_0000dc60 & 0xfb;
 }
 else {
  DAT_0000dc60 = DAT_0000dc60 | 4;
 }
 return;
}

/* @@ 0xFFF45E6A sub_FFF45E6A | 12B | ghidra | callers(0):  */
void sub_FFF45E6A(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dc60 = DAT_0000dc60 & 0xfd;
 }
 else {
  DAT_0000dc60 = DAT_0000dc60 | 2;
 }
 return;
}

/* @@ 0xFFF45E76 sub_FFF45E76 | 12B | ghidra | callers(0):  */
void sub_FFF45E76(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000dc60 = DAT_0000dc60 & 0xfe;
 }
 else {
  DAT_0000dc60 = DAT_0000dc60 | 1;
 }
 return;
}

/* @@ 0xFFF45E82 sub_FFF45E82 | 97B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF45E82(void)
{
 byte bVar1;
 if (((((DAT_0000dc60 & 0xf) == 0) && (DAT_000037d6 == '\0')) && ((DAT_0000dc60 & 0x20) != 0)) &&
  ((bVar1 = sub_FFF4DCA1(), bVar1 != 8 || ((DAT_0000dc60 & 0x10) == 0)))) {
  DAT_0000dc60 = DAT_0000dc60 | 0xc0;
  bVar1 = DAT_0008c027;
  DAT_0008c027 = bVar1 | 0x10;
  return;
 }
 bVar1 = DAT_0008c027;
 DAT_0008c027 = bVar1 & 0xef;
 if ((DAT_0000dc60 & 0x80) != 0) {
  DAT_0000e9cb = '\a';
  DAT_0000dc60 = DAT_0000dc60 & 0x7f;
 }
 if (((DAT_0000dc60 & 0x40) != 0) && (DAT_0000e9cb == '\0')) {
  DAT_0000dc60 = DAT_0000dc60 & 0xbf;
 }
 return;
}

/* @@ 0xFFF45EE3 sub_FFF45EE3 | 40B | ghidra | callers(2): sub_FFF45F56, sub_FFF45F85 */
void sub_FFF45EE3(undefined1 *param_1,uint param_2)
{
 undefined2 *puVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 DAT_00003774 = (undefined2)uVar2;
 puVar1 = &DAT_0000dc2d;
 for (; uVar2 != 0; uVar2 = uVar2 - 1) {
  *(undefined1 *)puVar1 = *param_1;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
  param_1 = param_1 + 1;
 }
 sub_FFF45D3A();
 do {
 } while (DAT_000037d6 != '\0');
 return;
}

/* @@ 0xFFF45F0B sub_FFF45F0B | 75B | ghidra | callers(2): sub_FFF45F56, sub_FFF45F85 */
undefined4 sub_FFF45F0B(undefined1 *param_1,short param_2)
{
 undefined1 *puVar1;
 int iVar2;
 undefined4 uVar3;
 uVar3 = 1;
 DAT_00003fd6 = param_2;
 do {
  if (DAT_00003fd6 == 0) {
   return 1;
  }
  if (DAT_000037d5 != '\0') {
   sub_FFF45D3A();
  }
 } while (DAT_000037d8 == '\0');
 if (DAT_000037d2 == 2) {
  puVar1 = &DAT_000037a5;
  for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = *puVar1;
   param_1 = param_1 + 1;
   puVar1 = puVar1 + 1;
  }
  uVar3 = 0;
 }
 DAT_000037d8 = 0;
 return uVar3;
}

/* @@ 0xFFF45F56 sub_FFF45F56 | 47B | ghidra | callers(1): sub_FFF063A0 */
undefined4 sub_FFF45F56(void)
{
 int iVar1;
 undefined4 uVar2;
 undefined4 local_c;
 undefined1 local_8;
 local_c = 0x4c13393;
 local_8 = 0xff;
 sub_FFF45EE3((undefined1 *)&local_c,5);
 iVar1 = sub_FFF45F0B((undefined1 *)&local_c,10000);
 uVar2 = 1;
 if ((iVar1 == 0) && (local_c._0_1_ == -0x3f)) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF45F85 sub_FFF45F85 | 71B | ghidra | callers(1): sub_FFF062B6 */
int sub_FFF45F85(int param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 *puVar4;
 int iVar5;
 int iVar6;
 undefined2 local_1c;
 undefined1 auStack_1a [8];
 undefined1 local_12;
 iVar5 = 1;
 puVar4 = (undefined1 *)(param_1 + 4);
 iVar6 = 0x20;
 do {
  local_1c = 0xacf;
  puVar1 = auStack_1a;
  puVar2 = puVar4;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  local_12 = 0xff;
  sub_FFF45EE3((undefined1 *)&local_1c,0xb);
  iVar3 = sub_FFF45F0B((undefined1 *)&local_1c,0x1e);
  puVar4 = puVar4 + 8;
  if ((iVar3 == 0) && (local_1c._0_1_ == -0x32)) {
   iVar5 = 0;
  }
  else if (iVar5 != 0) {
   return iVar5;
  }
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 return iVar5;
}

/* @@ 0xFFF45FCC sub_FFF45FCC | 9B | ghidra | callers(2): sub_FFF44187, sub_FFF65B7E */
undefined1 sub_FFF45FCC(void)
{
 return DAT_0000dbd1;
}

/* @@ 0xFFF45FD5 sub_FFF45FD5 | 10B | ghidra | callers(2): sub_FFF43FC3, sub_FFF4490E */
void sub_FFF45FD5(void)
{
 DAT_0000dbd1 = 1;
 return;
}

/* @@ 0xFFF45FDF sub_FFF45FDF | 19B | ghidra | callers(1): sub_FFF43DFA */
void sub_FFF45FDF(void)
{
 if ((DAT_0000dbe0 & 4) != 0) {
  DAT_0000dbd1 = 0;
 }
 return;
}

/* @@ 0xFFF45FF2 sub_FFF45FF2 | 90B | ghidra | callers(2): sub_FFF44E23, sub_FFF44E47 */
void sub_FFF45FF2(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000dbe2 = 0;
 DAT_0000dbe4 = 0;
 puVar1 = &DAT_0000dbe5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbed;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbf5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dbfd;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dc09;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000dc0b = 0;
 DAT_0000dbd1 = 0;
 return;
}

/* @@ 0xFFF4604C sub_FFF4604C | 110B | ghidra | callers(1): sub_FFF43F29 | strings:             ;          */
undefined4 sub_FFF4604C(void)
{
 bool bVar2;
 int iVar1;
 undefined4 uVar3;
 uVar3 = 0;
 if ((((DAT_0000dc0b & 8) != 0) || (bVar2 = sub_FFF454E8(), bVar2)) ||
  ((iVar1 = sub_FFF7B5FB(&DAT_0000dbfd,"            ",0xc), iVar1 == 0 &&
   (((iVar1 = sub_FFF7B5FB(&DAT_0000dbf5,"        ",8), iVar1 == 0 &&
    (iVar1 = sub_FFF7B5FB(&DAT_0000dbed,"        ",8), iVar1 == 0)) &&
   (iVar1 = sub_FFF7B5FB(&DAT_0000dbe5,"        ",8), iVar1 == 0)))))) {
  uVar3 = 1;
 }
 return uVar3;
}

