/* @@ 0xFFF6DA47 sub_FFF6DA47 | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA47(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120db;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA54 sub_FFF6DA54 | 9B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA54(undefined4 param_1)
{
 DAT_000120e3 = param_1;
 return;
}

/* @@ 0xFFF6DA5D sub_FFF6DA5D | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA5D(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120e7;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA6A sub_FFF6DA6A | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA6A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120ea;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA77 sub_FFF6DA77 | 14B | ghidra | callers(1): sub_FFF4655C */
void sub_FFF6DA77(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120ed;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA85 sub_FFF6DA85 | 14B | ghidra | callers(1): sub_FFF4A675 */
void sub_FFF6DA85(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00012101;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA93 sub_FFF6DA93 | 601B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF6DA93(void)
{
 int iVar1;
 uint uVar2;
 char cVar3;
 bool bVar4;
 char cVar5;
 char cVar6;
 char local_10 [4];
 if ((DAT_00011a24 == '\x04') || (DAT_00011a24 == '\x03')) {
  cVar5 = '\x01';
 }
 else {
  cVar5 = '\0';
 }
 iVar1 = sub_FFF6D7C9(local_10);
 if (iVar1 == 0) {
  if (DAT_00012144 == '\x03') {
   DAT_00012144 = '\0';
  }
  goto LAB_fff6db54;
 }
 if (iVar1 != -1) goto LAB_fff6db54;
 cVar6 = '\0';
 if ((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) {
  if (local_10[0] == '\x01') {
   sub_FFF6593C(4);
  }
  else if (local_10[0] == '\x02') {
   if (DAT_00012144 == '\0') {
    sub_FFF6593C(8);
   }
   cVar6 = '\x01';
  }
  else {
   if (local_10[0] == '\x03') {
    uVar2 = 4;
   }
   else {
    if (local_10[0] != '\x04') goto LAB_fff6db35;
    uVar2 = 0xc;
   }
   sub_FFF6593C(uVar2);
   DAT_000120bd = '\x01';
  }
LAB_fff6db35:
  if (local_10[0] != '\x02') {
   cVar3 = '\0';
   goto LAB_fff6db3b;
  }
 }
 else {
  sub_FFF6593C(4);
  cVar3 = '\x01';
LAB_fff6db3b:
  sub_FFF6D9C0(cVar3);
  DAT_0001267c = DAT_0001267d;
 }
 DAT_00012144 = cVar6;
LAB_fff6db54:
 if (DAT_0000c3ee != DAT_00012145) {
  if (DAT_0000c3ee == '\0') {
   sub_FFF6D9C0('\x01');
  }
  DAT_00012145 = DAT_0000c3ee;
 }
 if (cVar5 != DAT_00012146) {
  if (cVar5 == '\0') {
   sub_FFF6D9C0('\x01');
  }
  DAT_00012146 = cVar5;
 }
 if (DAT_00012149 != '\0') {
  if ((DAT_0000e9e3 & 1) != 0) {
   DAT_000036fe = 0;
  }
  if (0x1d4c < DAT_000036fe) {
   sub_FFF6D9C0('\0');
  }
 }
 if ((DAT_0001161f != '\0') && (DAT_0001161f = '\0', DAT_00012144 == '\x01')) {
  DAT_00012144 = '\x02';
 }
 if (((cVar5 == '\0') || (DAT_000120bd != '\0')) || (DAT_00012144 == '\x01')) {
  DAT_0001267d = DAT_0001267c;
 }
 if ((cVar5 == '\0') || (DAT_00011a26 != '\0')) {
  DAT_000120bd = '\0';
  DAT_00012144 = '\0';
 }
 else if (((uint)DAT_0001267c != (uint)DAT_0001267d) &&
     (bVar4 = sub_FFF6D7FD(&DAT_0001214a + (uint)DAT_0001267d * 0x85,DAT_0000c338 * 5,
                DAT_0000c3ef,DAT_0000c3f0), !bVar4)) {
  DAT_0001267d = DAT_0001267d + 1;
  if (DAT_00012144 == '\x02') {
   DAT_00012144 = '\x03';
  }
  if (9 < DAT_0001267d) {
   DAT_0001267d = 0;
  }
  DAT_000036fe = 0;
  DAT_00012149 = '\x01';
 }
 if (((DAT_00012147 != '\0') && (DAT_0001267c == DAT_0001267d)) &&
  (bVar4 = sub_FFF6D847(DAT_00012147 == '\x02'), !bVar4)) {
  DAT_00012147 = '\0';
  DAT_00012149 = '\0';
 }
 if ((DAT_00012148 != '\0') && (DAT_0001267c == DAT_0001267d)) {
  DAT_00012148 = '\0';
  sub_FFF6D881();
 }
 return;
}

/* @@ 0xFFF6DCEC sub_FFF6DCEC | 91B | ghidra | callers(1): sub_FFF6D983 */
void sub_FFF6DCEC(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 uVar4 = (uint)DAT_0001267c;
 if (9 < uVar4) {
  uVar4 = 0;
 }
 puVar1 = &DAT_0001214a + uVar4 * 0x85;
 puVar2 = &DAT_000120be;
 for (iVar3 = 0x85; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 uVar4 = uVar4 + 1 & 0xff;
 if (9 < uVar4) {
  uVar4 = 0;
 }
 if ((uVar4 == DAT_0001267d) && (DAT_0001267d = DAT_0001267d + 1, 9 < DAT_0001267d)) {
  DAT_0001267d = 0;
 }
 DAT_0001267c = (char)uVar4;
 return;
}

/* @@ 0xFFF6DD47 sub_FFF6DD47 | 86B | ghidra | callers(3): sub_FFF6D3AB, sub_FFF6E71A, sub_FFF6F81B */
undefined4 sub_FFF6DD47(undefined1 *param_1,int param_2,int param_3,uint param_4,uint param_5)
{
 uint uVar1;
 uint uVar2;
 undefined4 uVar3;
 uint uVar4;
 uVar3 = 0;
 if (param_4 != 0xffffffff) {
  uVar4 = 0;
  while( true ) {
   uVar1 = uVar4 & 0xff;
   uVar2 = *(uint *)(uVar1 * 8 + param_3 + 4);
   if ((uVar2 == 0xffffffff) || (param_5 >> 0x18 <= uVar1)) break;
   if (uVar2 == param_4) {
    *param_1 = (char)uVar4;
    uVar4 = *(uint *)(param_2 + 4);
    uVar3 = 1;
    goto LAB_fff6dd84;
   }
   uVar4 = uVar1 + 1;
  }
  uVar4 = *(uint *)(param_2 + 4);
  if (uVar4 == param_4) {
   uVar3 = 1;
  }
LAB_fff6dd84:
  if (((uVar4 <= param_4) || (uVar4 == 0xffffffff)) &&
   (param_4 <= *(uint *)(param_3 + 4 + ((param_5 >> 0x18) - 1) * 8))) {
   return uVar3;
  }
 }
 return 2;
}

/* @@ 0xFFF6DD9D sub_FFF6DD9D | 7B | ghidra | callers(7): sub_FFF6D3AB, sub_FFF6D59D, sub_FFF6E71A, sub_FFF6E90C, sub_FFF6F81B */
undefined * sub_FFF6DD9D(void)
{
 return &DAT_00012680;
}

/* @@ 0xFFF6DDA4 sub_FFF6DDA4 | 51B | ghidra | callers(5): sub_FFF6D59D, sub_FFF6E90C, sub_FFF6F9FF, sub_FFF6FB92, sub_FFF6FC00 */
int sub_FFF6DDA4(undefined4 param_1,undefined4 param_2,int *param_3,int param_4,int *param_5)
{
 int iVar1;
 iVar1 = sub_FFF6DE67(param_1,param_2,param_4,param_5);
 if (iVar1 == 0) {
  if (param_4 == *param_5) {
   *param_3 = *param_3 + param_4;
  }
  else {
   iVar1 = sub_FFF6DE71(param_1,*param_3);
   if (iVar1 == 0) {
    iVar1 = -7;
   }
  }
 }
 return iVar1;
}

/* @@ 0xFFF6DDD7 sub_FFF6DDD7 | 19B | ghidra | callers(9): sub_FFF6D174, sub_FFF6D38E, sub_FFF6D6CF, sub_FFF6E4E3, sub_FFF6E6FD */
undefined4 sub_FFF6DDD7(void)
{
 undefined4 uVar1;
 if ((DAT_00011a24 == '\x03') || (uVar1 = 0, DAT_00011a24 == '\x04')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6DDEA sub_FFF6DDEA | 85B | ghidra | callers(6): sub_FFF6D3AB, sub_FFF6D753, sub_FFF6E71A, sub_FFF6EAC2, sub_FFF6F81B | strings: sd0a */
int sub_FFF6DDEA(int *param_1)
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
 char acStack_98 [8];
 undefined1 auStack_90 [4];
 undefined1 auStack_8c [12];
 char acStack_80 [72];
 uint local_38;
 int local_2c;
 pcVar3 = acStack_98;
 puVar6 = &aSd0a_1;
 iVar9 = -4;
 for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pcVar3 = *puVar6;
  pcVar3 = pcVar3 + 1;
  puVar6 = puVar6 + 1;
 }
 uVar4 = sub_FFF616A6(1,auStack_8c,auStack_90);
 iVar7 = 0;
 if (0 < (int)uVar4) {
  iVar9 = sub_FFF6E406(uVar4,'D');
  pcVar3 = acStack_98;
  if (iVar9 == 0) {
   pcVar5 = acStack_80;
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
    iVar7 = sub_FFF5DB66(local_2c,local_38);
   }
   else {
    iVar9 = -5;
   }
  }
 }
 *param_1 = iVar7;
 return iVar9;
}

/* @@ 0xFFF6DE3F sub_FFF6DE3F | 14B | ghidra | callers(3): sub_FFF6D3AB, sub_FFF6E71A, sub_FFF6F81B */
undefined4 sub_FFF6DE3F(undefined4 param_1,undefined4 param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF614C6(param_1,0,param_2);
 uVar2 = sub_FFF6E406(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF6DE4D sub_FFF6DE4D | 10B | ghidra | callers(4): sub_FFF6D59D, sub_FFF6E90C, sub_FFF6F9FF, sub_FFF6FC00 */
undefined4 sub_FFF6DE4D(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF61566(param_1,param_2,param_3,param_4);
 uVar2 = sub_FFF6E406(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF6DE57 sub_FFF6DE57 | 12B | ghidra | callers(3): sub_FFF6D6CF, sub_FFF6EA3E, sub_FFF6FC00 */
undefined4 sub_FFF6DE57(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF6158E(param_1,0);
 uVar2 = sub_FFF6E406(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF6DE63 sub_FFF6DE63 | 4B | ghidra | callers(3): sub_FFF6D3AB, sub_FFF6E71A, sub_FFF6F81B */
int sub_FFF6DE63(byte *param_1,undefined4 *param_2)
{
 int iVar1;
 iVar1 = sub_FFF5F54E(param_1,param_2);
 return iVar1;
}

/* @@ 0xFFF6DE67 sub_FFF6DE67 | 10B | ghidra | callers(1): sub_FFF6DDA4 */
undefined4 sub_FFF6DE67(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF615DE(param_1,param_2,param_3,param_4);
 uVar2 = sub_FFF6E406(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF6DE71 sub_FFF6DE71 | 10B | ghidra | callers(5): sub_FFF6D59D, sub_FFF6DDA4, sub_FFF6E90C, sub_FFF6F9FF, sub_FFF6FB92 */
undefined4 sub_FFF6DE71(undefined4 param_1,undefined4 param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF6171E(param_1,param_2);
 uVar2 = sub_FFF6E406(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF6DE7B sub_FFF6DE7B | 1292B | ghidra | callers(0):  */
int sub_FFF6DE7B(int *param_1,char param_2,uint param_3)
{
 short sVar1;
 uint uVar2;
 char *pcVar3;
 undefined1 *puVar4;
 uint uVar5;
 undefined *puVar6;
 int iVar7;
 bool bVar8;
 undefined4 *puVar9;
 byte bVar10;
 uint *puVar11;
 int iVar12;
 undefined4 *puVar13;
 byte bVar14;
 uint *puVar15;
 uint *puVar16;
 uint *puVar17;
 int iVar18;
 undefined4 *puVar19;
 undefined1 auStack_bc [56];
 byte local_84;
 byte local_83;
 byte local_82;
 byte local_80;
 byte local_7f;
 byte local_7e;
 byte local_7c;
 char local_7b;
 char local_7a;
 char local_79;
 char local_78 [2];
 short local_76;
 byte abStack_74 [4];
 byte abStack_70 [2];
 byte abStack_6e [3];
 byte abStack_6b [2];
 byte abStack_69 [2];
 byte abStack_67 [43];
 byte abStack_3c [20];
 byte local_28;
 byte local_27;
 undefined4 local_24;
 uVar2 = param_3 & 0xff;
 iVar18 = -1;
 sub_FFF5CDFA(auStack_bc);
 if (param_2 == '\0') {
  uVar2 = sub_FFF61405(*param_1);
  iVar18 = sub_FFF6E406(uVar2,'D');
  *param_1 = -1;
 }
 else if (param_2 == '\x01') {
  if (*param_1 == -1) {
   if (uVar2 == 0) {
    pcVar3 = "C:\\IC-7100\\RxLog";
   }
   else {
    pcVar3 = "C:\\IC-7100\\Decode\\Rtty";
    if (uVar2 == 1) {
     pcVar3 = "C:\\IC-7100\\QsoLog";
    }
   }
   uVar5 = sub_FFF613DD(pcVar3,param_1,auStack_bc);
   iVar18 = sub_FFF6E406(uVar5,'D');
   if (iVar18 == 0) {
    sub_FFF665AA(&local_84);
    uVar5 = sub_FFF1A958((uint)local_84);
    local_76 = (short)uVar5 + 2000;
    uVar5 = sub_FFF1A958((uint)local_83);
    local_78[0] = (char)uVar5;
    uVar5 = sub_FFF1A958((uint)local_82);
    local_79 = (char)uVar5;
    uVar5 = sub_FFF1A958((uint)local_80);
    local_7a = (char)uVar5;
    uVar5 = sub_FFF1A958((uint)local_7f);
    local_7b = (char)uVar5;
    uVar5 = sub_FFF1A958((uint)local_7e);
    local_7c = (byte)uVar5;
    DAT_00002668 = sub_FFF7AA96(&local_7c);
    DAT_00002698 = 0;
    if (uVar2 == 0) {
     _DAT_07003d3c = 0xffffffff;
     puVar4 = &DAT_07003d40;
     for (iVar7 = 0x40; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar4 = 0xff;
      puVar4 = puVar4 + 1;
     }
    }
    else if (uVar2 == 1) {
     _DAT_07003d84 = 0xffffffff;
     puVar4 = &DAT_07003d88;
     for (iVar7 = 0x40; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar4 = 0xff;
      puVar4 = puVar4 + 1;
     }
    }
    else if (uVar2 == 2) {
     _DAT_07003dcc = 0xffffffff;
     puVar4 = &DAT_07003dd0;
     for (iVar7 = 0x40; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar4 = 0xff;
      puVar4 = puVar4 + 1;
     }
    }
    else {
     _DAT_07003e14 = 0xffffffff;
     puVar4 = &DAT_07003e18;
     for (iVar7 = 0x40; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar4 = 0xff;
      puVar4 = puVar4 + 1;
     }
    }
   }
  }
  else {
   DAT_00002674 = abStack_74;
   DAT_00002678 = 0x37;
   uVar5 = sub_FFF61476(*param_1,&DAT_0000266c);
   puVar6 = (undefined *)sub_FFF6E3C4(uVar5);
   sVar1 = DAT_00002678;
   if (puVar6 == (undefined *)0x0) {
    iVar18 = 0;
    if (DAT_0000267a == '\x03') {
     local_24 = DAT_00002698;
     DAT_00002698 = DAT_0000269c;
     DAT_00002674 = abStack_3c;
     DAT_00002678 = 0x14;
     uVar5 = sub_FFF61476(*param_1,&DAT_0000266c);
     iVar7 = sub_FFF6E3C4(uVar5);
     if (((iVar7 == 0) && (sVar1 < 0x14)) && (DAT_0000267a == '\x01')) {
      bVar8 = sub_FFF5D1D9((int)DAT_00002674,&DAT_fff9d174 + uVar2 * 4,
                (uint)(byte)DAT_00002678);
      if (((bVar8) && (0x12 < sVar1)) &&
       ((iVar7 = sub_FFF1AE70(abStack_6b,6), iVar7 != 0 &&
        (iVar7 = sub_FFF1AE70(abStack_74,8), iVar7 != 0)))) {
       sub_FFF1AF11((char *)&local_28,abStack_74,4);
       local_76 = (ushort)local_28 * 100 + (ushort)local_27;
       sub_FFF1AF11(local_78,abStack_70,2);
       sub_FFF1AF11(&local_79,abStack_6e,2);
       sub_FFF1AF11(&local_7a,abStack_6b,2);
       sub_FFF1AF11(&local_7b,abStack_69,2);
       sub_FFF1AF11((char *)&local_7c,abStack_67,2);
       uVar5 = sub_FFF7AA96(&local_7c);
       if (uVar5 != 0xffffffff) {
        if (uVar5 < DAT_00002668) {
         if (uVar2 == 0) {
          if ((_DAT_07003d3c == 0xffffffff) || (_DAT_07003d3c < uVar5)) {
           _DAT_07003d38 = local_24;
           _DAT_07003d3c = uVar5;
          }
         }
         else if (uVar2 == 1) {
          if ((_DAT_07003d84 == 0xffffffff) || (_DAT_07003d84 < uVar5)) {
           _DAT_07003d80 = local_24;
           _DAT_07003d84 = uVar5;
          }
         }
         else if (uVar2 == 2) {
          if ((_DAT_07003dcc == 0xffffffff) || (_DAT_07003dcc < uVar5)) {
           _DAT_07003dc8 = local_24;
           _DAT_07003dcc = uVar5;
          }
         }
         else if ((_DAT_07003e14 == 0xffffffff) || (_DAT_07003e14 < uVar5)) {
          _DAT_07003e10 = local_24;
          _DAT_07003e14 = uVar5;
         }
        }
        else {
         puVar17 = (uint *)&DAT_07003dd4;
         puVar16 = (uint *)&DAT_07003d8c;
         puVar15 = (uint *)0x7003d44;
         puVar11 = (uint *)&DAT_07003e1c;
         bVar14 = 0;
         do {
          bVar10 = bVar14 + 1;
          if (uVar2 == 0) {
           if (*puVar15 <= uVar5) goto LAB_fff6e27c;
           iVar12 = (uint)bVar14 * 8;
           puVar13 = (undefined4 *)(&DAT_07003d40 + iVar12);
           puVar19 = (undefined4 *)(&DAT_07003d40 + (bVar14 + 1) * 8);
           uVar2 = (uint)(byte)(8 - bVar10);
           iVar7 = uVar2 * 8;
           if (puVar13 < puVar19) {
            puVar19 = puVar19 + uVar2 * 2;
            puVar9 = puVar13 + uVar2 * 2;
            while( true ) {
             puVar9 = (undefined4 *)((int)puVar9 + -1);
             puVar19 = (undefined4 *)((int)puVar19 + -1);
             if (iVar7 == 0) break;
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             iVar7 = iVar7 + -1;
            }
           }
           else {
            puVar9 = puVar13;
            for (; iVar7 != 0; iVar7 = iVar7 + -1) {
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             puVar19 = (undefined4 *)((int)puVar19 + 1);
             puVar9 = (undefined4 *)((int)puVar9 + 1);
            }
           }
           *puVar13 = local_24;
           *(uint *)(iVar12 + 0x7003d44) = uVar5;
           break;
          }
          if (uVar2 == 1) {
           if (*puVar16 <= uVar5) goto LAB_fff6e27c;
           iVar12 = (uint)bVar14 * 8;
           puVar13 = (undefined4 *)(&DAT_07003d88 + iVar12);
           puVar19 = (undefined4 *)(&DAT_07003d88 + (bVar14 + 1) * 8);
           uVar2 = (uint)(byte)(8 - bVar10);
           iVar7 = uVar2 * 8;
           if (puVar13 < puVar19) {
            puVar19 = puVar19 + uVar2 * 2;
            puVar9 = puVar13 + uVar2 * 2;
            while( true ) {
             puVar9 = (undefined4 *)((int)puVar9 + -1);
             puVar19 = (undefined4 *)((int)puVar19 + -1);
             if (iVar7 == 0) break;
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             iVar7 = iVar7 + -1;
            }
           }
           else {
            puVar9 = puVar13;
            for (; iVar7 != 0; iVar7 = iVar7 + -1) {
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             puVar19 = (undefined4 *)((int)puVar19 + 1);
             puVar9 = (undefined4 *)((int)puVar9 + 1);
            }
           }
           *puVar13 = local_24;
           *(uint *)(&DAT_07003d8c + iVar12) = uVar5;
           break;
          }
          if (uVar2 == 2) {
           if (*puVar17 <= uVar5) goto LAB_fff6e27c;
           iVar12 = (uint)bVar14 * 8;
           puVar13 = (undefined4 *)(&DAT_07003dd0 + iVar12);
           puVar19 = (undefined4 *)(&DAT_07003dd0 + (bVar14 + 1) * 8);
           uVar2 = (uint)(byte)(8 - bVar10);
           iVar7 = uVar2 * 8;
           if (puVar13 < puVar19) {
            puVar19 = puVar19 + uVar2 * 2;
            puVar9 = puVar13 + uVar2 * 2;
            while( true ) {
             puVar9 = (undefined4 *)((int)puVar9 + -1);
             puVar19 = (undefined4 *)((int)puVar19 + -1);
             if (iVar7 == 0) break;
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             iVar7 = iVar7 + -1;
            }
           }
           else {
            puVar9 = puVar13;
            for (; iVar7 != 0; iVar7 = iVar7 + -1) {
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             puVar19 = (undefined4 *)((int)puVar19 + 1);
             puVar9 = (undefined4 *)((int)puVar9 + 1);
            }
           }
           *puVar13 = local_24;
           *(uint *)(&DAT_07003dd4 + iVar12) = uVar5;
           break;
          }
          if (uVar5 < *puVar11) {
           iVar12 = (uint)bVar14 * 8;
           puVar13 = (undefined4 *)(&DAT_07003e18 + iVar12);
           puVar19 = (undefined4 *)(&DAT_07003e18 + (bVar14 + 1) * 8);
           uVar2 = (uint)(byte)(8 - bVar10);
           iVar7 = uVar2 * 8;
           if (puVar13 < puVar19) {
            puVar19 = puVar19 + uVar2 * 2;
            puVar9 = puVar13 + uVar2 * 2;
            while( true ) {
             puVar9 = (undefined4 *)((int)puVar9 + -1);
             puVar19 = (undefined4 *)((int)puVar19 + -1);
             if (iVar7 == 0) break;
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             iVar7 = iVar7 + -1;
            }
           }
           else {
            puVar9 = puVar13;
            for (; iVar7 != 0; iVar7 = iVar7 + -1) {
             *(undefined1 *)puVar19 = *(undefined1 *)puVar9;
             puVar19 = (undefined4 *)((int)puVar19 + 1);
             puVar9 = (undefined4 *)((int)puVar9 + 1);
            }
           }
           *puVar13 = local_24;
           *(uint *)(&DAT_07003e1c + iVar12) = uVar5;
           break;
          }
LAB_fff6e27c:
          puVar11 = puVar11 + 2;
          puVar15 = puVar15 + 2;
          puVar16 = puVar16 + 2;
          puVar17 = puVar17 + 2;
          bVar14 = bVar10;
         } while (bVar10 < 8);
        }
       }
      }
     }
    }
    DAT_00002698 = DAT_0000269c;
   }
   else if (puVar6 == &DAT_ffffb97e) {
    uVar2 = sub_FFF61405(*param_1);
    iVar18 = sub_FFF6E406(uVar2,'D');
    *param_1 = -1;
   }
  }
 }
 else if (param_2 == '\x02') {
  sub_FFF665AA(&local_84);
  uVar5 = sub_FFF1A958((uint)local_84);
  local_76 = (short)uVar5 + 2000;
  uVar5 = sub_FFF1A958((uint)local_83);
  local_78[0] = (char)uVar5;
  uVar5 = sub_FFF1A958((uint)local_82);
  local_79 = (char)uVar5;
  uVar5 = sub_FFF1A958((uint)local_80);
  local_7a = (char)uVar5;
  uVar5 = sub_FFF1A958((uint)local_7f);
  local_7b = (char)uVar5;
  uVar5 = sub_FFF1A958((uint)local_7e);
  local_7c = (byte)uVar5;
  DAT_00002668 = sub_FFF7AA96(&local_7c);
  DAT_00002698 = 0;
  if (uVar2 == 0) {
   _DAT_07003d3c = 0xffffffff;
   puVar4 = &DAT_07003d40;
   for (iVar18 = 0x40; iVar18 != 0; iVar18 = iVar18 + -1) {
    *puVar4 = 0xff;
    puVar4 = puVar4 + 1;
   }
  }
  else if (uVar2 == 1) {
   _DAT_07003d84 = 0xffffffff;
   puVar4 = &DAT_07003d88;
   for (iVar18 = 0x40; iVar18 != 0; iVar18 = iVar18 + -1) {
    *puVar4 = 0xff;
    puVar4 = puVar4 + 1;
   }
  }
  else if (uVar2 == 2) {
   _DAT_07003dcc = 0xffffffff;
   puVar4 = &DAT_07003dd0;
   for (iVar18 = 0x40; iVar18 != 0; iVar18 = iVar18 + -1) {
    *puVar4 = 0xff;
    puVar4 = puVar4 + 1;
   }
  }
  else {
   _DAT_07003e14 = 0xffffffff;
   puVar4 = &DAT_07003e18;
   for (iVar18 = 0x40; iVar18 != 0; iVar18 = iVar18 + -1) {
    *puVar4 = 0xff;
    puVar4 = puVar4 + 1;
   }
  }
  iVar18 = 0;
 }
 return iVar18;
}

/* @@ 0xFFF6E387 sub_FFF6E387 | 1299B | ghidra | callers(2): sub_FFF6D22D, sub_FFF6D6CF */
void sub_FFF6E387(int *param_1,char param_2)
{
 sub_FFF6DE7B(param_1,param_2,0);
 return;
}

/* @@ 0xFFF6E38E sub_FFF6E38E | 1299B | ghidra | callers(2): sub_FFF6E59C, sub_FFF6EA3E */
void sub_FFF6E38E(int *param_1,char param_2)
{
 sub_FFF6DE7B(param_1,param_2,1);
 return;
}

/* @@ 0xFFF6E395 sub_FFF6E395 | 1299B | ghidra | callers(4): sub_FFF6E387, sub_FFF6E38E, sub_FFF6E39C, sub_FFF6F6F8 | strings: C:\IC-7100\RxLog; C:\IC-7100\Decode\Rtty; C:\IC-7100\QsoLog */
void sub_FFF6E395(int *param_1,char param_2)
{
 sub_FFF6DE7B(param_1,param_2,2);
 return;
}

/* @@ 0xFFF6E39C sub_FFF6E39C | 1299B | ghidra | callers(1): sub_FFF6F6F8 */
void sub_FFF6E39C(int *param_1,char param_2)
{
 sub_FFF6DE7B(param_1,param_2,3);
 return;
}

/* @@ 0xFFF6E3A3 sub_FFF6E3A3 | 11B | ghidra | callers(2): sub_FFF6D22D, sub_FFF6D6CF */
undefined4 sub_FFF6E3A3(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 sub_FFF652BD(param_1,6,(char *)0x0);
 return 0;
}

/* @@ 0xFFF6E3AE sub_FFF6E3AE | 11B | ghidra | callers(2): sub_FFF6E59C, sub_FFF6EA3E */
undefined4 sub_FFF6E3AE(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 sub_FFF652BD(param_1,5,(char *)0x0);
 return 0;
}

/* @@ 0xFFF6E3B9 sub_FFF6E3B9 | 11B | ghidra | callers(2): sub_FFF6F6F8, sub_FFF6FC00 */
undefined4 sub_FFF6E3B9(int param_1)
{
 sub_FFF652BD(param_1,7,(char *)0x0);
 return 0;
}

/* @@ 0xFFF6E3C4 sub_FFF6E3C4 | 66B | ghidra | callers(1): sub_FFF6E395 */
int sub_FFF6E3C4(uint param_1)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *extraout_R3;
 undefined4 *puVar3;
 undefined4 *extraout_R4;
 puVar2 = &DAT_0001267e;
 puVar3 = (undefined4 *)&DAT_0001267f;
 DAT_0001267e = DAT_0001267e + '\x01';
 DAT_0001267f = 1;
 if ((int)param_1 < 1) {
  iVar1 = 2;
 }
 else {
  do {
   iVar1 = sub_FFF5FAC8(param_1,1,puVar2,puVar3);
   if (iVar1 == 0) break;
   puVar2 = extraout_R3;
   puVar3 = extraout_R4;
  } while (-1 < iVar1);
 }
 DAT_0001267e = DAT_0001267e + -1;
 return iVar1;
}

/* @@ 0xFFF6E406 sub_FFF6E406 | 70B | ghidra | callers(7): sub_FFF6DDEA, sub_FFF6DE3F, sub_FFF6DE4D, sub_FFF6DE57, sub_FFF6DE67 */
undefined4 sub_FFF6E406(uint param_1,char param_2)
{
 undefined *puVar1;
 undefined4 uVar2;
 undefined1 *puVar3;
 undefined1 *extraout_R3;
 undefined4 *puVar4;
 undefined4 *extraout_R4;
 puVar3 = &DAT_0001267e;
 puVar4 = (undefined4 *)&DAT_0001267f;
 DAT_0001267e = DAT_0001267e + '\x01';
 DAT_0001267f = 1;
 if ((int)param_1 < 1) {
  puVar1 = (undefined *)0x2;
 }
 else {
  do {
   puVar1 = (undefined *)sub_FFF5FAC8(param_1,1,puVar3,puVar4);
   if (puVar1 == (undefined *)0x0) break;
   puVar3 = extraout_R3;
   puVar4 = extraout_R4;
  } while (-1 < (int)puVar1);
 }
 DAT_0001267e = DAT_0001267e + -1;
 uVar2 = sub_FFF5CE63(puVar1,param_2);
 return uVar2;
}

/* @@ 0xFFF6E44C sub_FFF6E44C | 19B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF6E44C(void)
{
 DAT_0001267e = 0;
 DAT_0001267f = 0;
 return;
}

/* @@ 0xFFF6E45F sub_FFF6E45F | 19B | ghidra | callers(1): sub_FFF64B25 */
byte sub_FFF6E45F(void)
{
 return DAT_0001267e | DAT_0001267f;
}

/* @@ 0xFFF6E472 sub_FFF6E472 | 10B | ghidra | callers(1): sub_FFF64B25 */
void sub_FFF6E472(void)
{
 DAT_0001267f = 0;
 return;
}

/* @@ 0xFFF6E47C sub_FFF6E47C | 103B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6E47C(void)
{
 DAT_0001277a = 0;
 DAT_0001277c = 0;
 DAT_0001277b = 0;
 sub_FFF6BF81(&DAT_000088d0,0,0);
 DAT_000088d4 = 0;
 DAT_0001277f = 0;
 DAT_00002794 = 0xffffffff;
 DAT_00002798 = 0;
 DAT_0001277d = 0;
 DAT_0001277e = 0;
 DAT_000026a0 = DAT_000026a0 & 0x1f;
 return;
}

/* @@ 0xFFF6E4E3 sub_FFF6E4E3 | 185B | ghidra | callers(1): sub_FFF430BC */
char sub_FFF6E4E3(void)
{
 int iVar1;
 byte bVar2;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 uVar3;
 undefined *puVar4;
 undefined *extraout_R3;
 char local_c [4];
 iVar1 = sub_FFF6DDD7();
 if (DAT_0001277e != '\0') {
  return DAT_0001277e;
 }
 if ((((iVar1 == 0) && ((DAT_000026a0 & 0x80) == 0)) && (DAT_0001277a < '\x01')) &&
  (DAT_0001277d == '\0')) {
  return '\0';
 }
 iVar1 = 0;
 local_c[0] = '\0';
 sub_FFF6E59C();
 if (DAT_0001277a < '\x01') goto LAB_fff6e57d;
 if (DAT_0001277a == '\x01') {
  puVar4 = &DAT_0001277c;
  uVar3 = extraout_R2;
  if (DAT_0001277c < 2) {
   iVar1 = sub_FFF6E71A();
   uVar3 = extraout_R2_00;
   puVar4 = extraout_R3;
  }
  if (iVar1 == 0) {
   iVar1 = sub_FFF6E90C(local_c,uVar3,puVar4);
   goto LAB_fff6e570;
  }
 }
 else {
  if (DAT_0001277a == '\x02') {
   bVar2 = 0;
   if (DAT_00012780 == '\0') {
    bVar2 = DAT_0001277c;
   }
   iVar1 = sub_FFF6EA3E(bVar2);
  }
LAB_fff6e570:
  if ((iVar1 == 0) && (local_c[0] != '\0')) goto LAB_fff6e57d;
 }
 sub_FFF6EAEE((char)iVar1);
LAB_fff6e57d:
 sub_FFF6E6FD();
 if (DAT_0001277d != '\0') {
  DAT_0001277d = '\0';
  DAT_0001277e = '\x01';
  sub_FFF6EA3E(0);
 }
 return DAT_0001277e;
}

/* @@ 0xFFF6E59C sub_FFF6E59C | 353B | ghidra | callers(1): sub_FFF6E4E3 */
void sub_FFF6E59C(void)
{
 uint uVar1;
 uint uVar2;
 uint extraout_R2;
 uint extraout_R2_00;
 uint uVar3;
 uint extraout_R3;
 byte local_24;
 byte local_23;
 byte local_22;
 byte local_20;
 byte local_1f;
 byte local_1e;
 byte local_1c;
 undefined1 local_1b;
 undefined1 local_1a;
 undefined1 local_19;
 undefined1 local_18;
 short local_16;
 sub_FFF665AA(&local_24);
 uVar1 = sub_FFF1A958((uint)local_24);
 local_16 = (short)uVar1 + 2000;
 uVar1 = sub_FFF1A958((uint)local_23);
 local_18 = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_22);
 local_19 = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_20);
 local_1a = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_1f);
 local_1b = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_1e);
 local_1c = (byte)uVar1;
 uVar2 = sub_FFF7AA96(&local_1c);
 uVar1 = extraout_R2;
 uVar3 = DAT_000026d4;
 if (((DAT_000026d4 == 0xffffffff) && (DAT_000026dc == 0xffffffff)) || (DAT_0001277f != '\0')) {
LAB_fff6e675:
  if (DAT_0001277f != '\x01') goto LAB_fff6e69c;
 }
 else {
  if ((DAT_000026d4 == 0xffffffff) || (DAT_000026d4 <= uVar2)) {
   uVar1 = 0;
   while( true ) {
    uVar1 = uVar1 & 0xff;
    if (((&DAT_000026dc)[uVar1 * 2] == 0xffffffff) || (7 < uVar1)) break;
    if (((&DAT_000026dc)[uVar1 * 2] < uVar2) && (DAT_00002798 = uVar2, uVar1 != 0)) {
     DAT_00002798 = (&DAT_000026dc)[(uVar1 - 1) * 2];
    }
    uVar1 = uVar1 + 1;
   }
   uVar3 = DAT_00002798;
   if (((uVar1 != 8) || (uVar2 <= DAT_000026dc)) ||
    ((uVar2 <= DAT_00002714 && (0xe0f < DAT_00002714 - uVar2)))) goto LAB_fff6e675;
  }
  else {
   DAT_00002798 = 0;
   uVar3 = DAT_000026d4;
  }
  DAT_0001277f = '\x01';
 }
 if ((uVar2 < DAT_00002798) && (1 < DAT_0001277c)) {
  sub_FFF6E38E(&DAT_00002794,'\x02');
  uVar1 = extraout_R2_00;
  uVar3 = extraout_R3;
 }
LAB_fff6e69c:
 if ((DAT_0001277c == 2) && (10 < (byte)DAT_0000da0e)) {
  DAT_0000da0e._1_1_ = 0;
  if (DAT_0001277f == '\x01') {
   sub_FFF6E38E(&DAT_00002794,'\x01');
   if (DAT_00002794 == -1) {
    DAT_0001277f = 0;
    sub_FFF6EC68();
    return;
   }
  }
  else if ((DAT_00002744 != '\x02') && (DAT_00002744 != '\x03')) {
   sub_FFF6E3AE(0x2718,uVar1,uVar3,&DAT_00002718);
  }
 }
 return;
}

/* @@ 0xFFF6E6FD sub_FFF6E6FD | 29B | ghidra | callers(1): sub_FFF6E4E3 */
void sub_FFF6E6FD(void)
{
 int iVar1;
 if (((DAT_000026a0 & 0x80) == 0) || (iVar1 = sub_FFF6DDD7(), iVar1 != 0)) {
  return;
 }
 sub_FFF6EA3E(0);
 sub_FFF6EAEE('\x01');
 return;
}

/* @@ 0xFFF6E71A sub_FFF6E71A | 498B | ghidra | callers(1): sub_FFF6E4E3 | strings: C:\IC-7100\QsoLog; .csv */
int sub_FFF6E71A(void)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 uint uVar4;
 undefined *puVar5;
 char *pcVar6;
 int iVar7;
 int iVar8;
 undefined4 uVar9;
 undefined1 auStack_30 [4];
 int local_2c;
 byte local_28 [4];
 int local_24;
 iVar8 = 0;
 local_2c = 0;
 DAT_0001277c = 0;
 sub_FFF6BF81(&DAT_000088d0,(uint)DAT_00012781,DAT_00012782);
 DAT_000088d4 = DAT_000088de;
 iVar2 = sub_FFF5E522(auStack_30,0x40,0);
 if (iVar2 == 0) {
  DAT_0001277c = 1;
  iVar2 = sub_FFF6DDEA(&local_2c);
  if (local_2c == 0) {
   iVar2 = -7;
   goto LAB_fff6e8fd;
  }
  if (iVar2 == 0) {
   pcVar3 = &DAT_000026a1;
   pcVar6 = "C:\\IC-7100\\QsoLog";
   for (iVar7 = 0x11; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pcVar3 = *pcVar6;
    pcVar3 = pcVar3 + 1;
    pcVar6 = pcVar6 + 1;
   }
   sub_FFF64ED7(&DAT_000026b2,&DAT_000088d6);
   pcVar3 = &DAT_000026a1;
   iVar7 = -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   pcVar6 = ".csv";
   pcVar3 = pcVar3 + -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   local_28[0] = 0;
   uVar9 = 0xfff6e7c6;
   uVar4 = sub_FFF7AA96(&DAT_000088d6);
   iVar7 = sub_FFF6DD47(local_28,0x26d0,0x26d8,uVar4,CONCAT13(8,(int3)uVar9));
   if (iVar7 == 1) {
    DAT_00002790 = *(undefined4 *)(&DAT_000026d8 + (uint)local_28[0] * 8);
LAB_fff6e856:
    if (iVar7 == 1) {
LAB_fff6e85a:
     iVar2 = sub_FFF6DE63(&DAT_000026a1,&DAT_000026cc);
     DAT_000026a0 = DAT_000026a0 & 0x9f;
     if (DAT_000026cc < 0x200) {
      puVar5 = sub_FFF6DD9D();
      uVar4 = sub_FFF6C61F(puVar5,DAT_000088d0);
      if (DAT_000026cc < uVar4) {
       DAT_000026a0 = DAT_000026a0 | 0x60;
      }
     }
    }
    else {
     DAT_000026d4 = sub_FFF7AA96(&DAT_000088d6);
     _DAT_000026d0 = DAT_00002768;
     local_24 = DAT_000026d4;
     sub_FFF6522B(0x2718,'\0');
     DAT_0000274c = DAT_00001444;
     DAT_00002754 = DAT_00002754 + 1;
     DAT_00002790 = DAT_00002768;
     DAT_000026cc = 0;
     DAT_000026a0 = DAT_000026a0 & 0xdf | 0x40;
    }
    DAT_0001277c = 2;
   }
   else if (((int)DAT_00002754 < 0) || (&DAT_000f4240 <= DAT_00002754)) {
    iVar8 = 3;
   }
   else {
    sub_FFF5CDFA(&DAT_00002758);
    DAT_0000275c = DAT_00002754;
    DAT_00002760 = sub_FFF651DE(0x2718,'\0');
    iVar2 = sub_FFF6DE3F(&DAT_000026a1,&DAT_00002758);
    DAT_00002790 = 0;
    if (iVar2 == -6) {
     DAT_00002790 = DAT_00002768;
     goto LAB_fff6e85a;
    }
    if (iVar2 == 0) goto LAB_fff6e856;
   }
  }
 }
 if (iVar2 == 0) {
  return iVar8;
 }
LAB_fff6e8fd:
 if (iVar8 == 0) {
  iVar8 = sub_FFF6EAC2((char)iVar2);
 }
 return iVar8;
}

/* @@ 0xFFF6E90C sub_FFF6E90C | 306B | ghidra | callers(1): sub_FFF6E4E3 */
undefined4 sub_FFF6E90C(undefined1 *param_1,undefined4 param_2,undefined *param_3)
{
 char *pcVar1;
 undefined *puVar2;
 uint uVar3;
 int iVar4;
 undefined4 uVar5;
 char cVar6;
 int iStack_1c;
 pcVar1 = DAT_0000279c;
 DAT_0001277c = 2;
 DAT_000088d4 = DAT_000088de;
 if ((DAT_000026a0 & 0x80) == 0) {
  sub_FFF5CDFA(&DAT_00002758);
  DAT_00002764 = DAT_00002790;
  iVar4 = sub_FFF6DE4D(&DAT_000026a1,9,&DAT_000026c8,&DAT_00002758);
  if (iVar4 != 0) goto LAB_fff6ea32;
  DAT_0000da0e._1_1_ = 0;
  DAT_000026a0 = DAT_000026a0 | 0x80;
  if (DAT_00002740 < DAT_0000273c) {
   DAT_00002744 = 0;
  }
 }
 if ((DAT_000026a0 & 0x20) != 0) {
  DAT_000026a0 = DAT_000026a0 & 0xdf;
  DAT_000026cc = 0;
  iVar4 = sub_FFF6DE71(DAT_000026c8,0);
  if (iVar4 != 0) goto LAB_fff6ea32;
 }
 puVar2 = sub_FFF6DD9D();
 if ((DAT_000026a0 & 0x40) != 0) {
  uVar3 = sub_FFF6C61F(puVar2,DAT_000088d0);
  iVar4 = sub_FFF6DDA4(DAT_000026c8,puVar2,(int *)&DAT_000026cc,uVar3,&iStack_1c);
  if (iVar4 != 0) goto LAB_fff6ea32;
  DAT_000026a0 = DAT_000026a0 & 0xbf;
 }
 uVar3 = sub_FFF6C83B(puVar2,pcVar1,&DAT_000088d0);
 if ((uVar3 + DAT_000026cc < 0x80000000) && (DAT_000026cc <= uVar3 + DAT_000026cc)) {
  iVar4 = sub_FFF6DDA4(DAT_000026c8,puVar2,(int *)&DAT_000026cc,uVar3,&iStack_1c);
  cVar6 = (char)iVar4;
 }
 else {
  uVar5 = sub_FFF6EA3E(0);
  cVar6 = (char)uVar5;
  if (cVar6 == '\0') {
   *param_1 = 1;
  }
 }
 iVar4 = (int)cVar6;
 if (iVar4 == 0) {
  return 0;
 }
LAB_fff6ea32:
 uVar5 = sub_FFF6EAC2((char)iVar4);
 return uVar5;
}

/* @@ 0xFFF6EA3E sub_FFF6EA3E | 132B | ghidra | callers(4): sub_FFF6E4E3, sub_FFF6E6FD, sub_FFF6E90C, sub_FFF6EAEE */
undefined4 sub_FFF6EA3E(undefined1 param_1)
{
 int iVar1;
 undefined4 in_R2;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 in_R3;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 uVar2;
 uVar2 = 0;
 if (DAT_00002794 != -1) {
  sub_FFF6E38E(&DAT_00002794,'\0');
  in_R2 = extraout_R2;
  in_R3 = extraout_R3;
 }
 if (-1 < DAT_00002748) {
  DAT_00002744 = 2;
  sub_FFF6E3AE(0x2718,in_R2,in_R3,&DAT_00002718);
  in_R2 = extraout_R2_00;
  in_R3 = extraout_R3_00;
 }
 if ((DAT_000026a0 & 0x80) != 0) {
  DAT_000026a0 = DAT_000026a0 & 0x7f;
  iVar1 = sub_FFF6DE57(DAT_000026c8,in_R2,in_R3,&DAT_000026a0);
  DAT_000026c8 = 0xffffffff;
  if (iVar1 != 0) {
   DAT_0001277c = param_1;
   uVar2 = sub_FFF6EAC2((char)iVar1);
   return uVar2;
  }
  iVar1 = sub_FFF6DDD7();
  if (iVar1 == 0) {
   uVar2 = 1;
  }
 }
 DAT_0001277c = param_1;
 return uVar2;
}

/* @@ 0xFFF6EAC2 sub_FFF6EAC2 | 44B | ghidra | callers(3): sub_FFF6E71A, sub_FFF6E90C, sub_FFF6EA3E */
undefined4 sub_FFF6EAC2(char param_1)
{
 int iVar1;
 int local_4;
 if (param_1 != -7) {
  if (param_1 == -8) {
   return 4;
  }
  local_4 = 0;
  iVar1 = sub_FFF6DDEA(&local_4);
  if ((local_4 != 0) || (iVar1 != 0)) {
   return 1;
  }
 }
 return 2;
}

/* @@ 0xFFF6EAEE sub_FFF6EAEE | 74B | ghidra | callers(2): sub_FFF6E4E3, sub_FFF6E6FD */
void sub_FFF6EAEE(char param_1)
{
 undefined1 uVar1;
 if (param_1 == '\0') {
  sub_FFF35CF7();
  DAT_0001277a = 0;
 }
 else {
  uVar1 = 0;
  if (param_1 == '\x02') {
   uVar1 = DAT_0001277c;
  }
  sub_FFF6EA3E(uVar1);
  sub_FFF35CF7();
  DAT_0001277a = 0xff;
 }
 DAT_0001277b = param_1;
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF6EB38 sub_FFF6EB38 | 52B | ghidra | callers(1): sub_FFF6EF1D */
int sub_FFF6EB38(undefined1 *param_1)
{
 int iVar1;
 undefined1 uVar2;
 sub_FFF35CF7();
 uVar2 = DAT_0001277b;
 iVar1 = (int)DAT_0001277a;
 sub_FFF35D14();
 *param_1 = 0;
 if (iVar1 == -1) {
  *param_1 = uVar2;
  DAT_0001277a = '\0';
 }
 return iVar1;
}

/* @@ 0xFFF6EB6C sub_FFF6EB6C | 74B | ghidra | callers(1): sub_FFF6EF1D */
bool sub_FFF6EB6C(undefined4 param_1,undefined2 param_2,undefined1 param_3,undefined1 param_4)
{
 bool bVar1;
 sub_FFF35CF7();
 bVar1 = DAT_0001277a == '\0';
 if (bVar1) {
  DAT_0001277a = '\x01';
  DAT_0000279c = param_1;
  DAT_000088de = param_2;
  DAT_00012781 = param_3;
  DAT_00012782 = param_4;
 }
 sub_FFF35D14();
 return !bVar1;
}

/* @@ 0xFFF6EBB6 sub_FFF6EBB6 | 44B | ghidra | callers(1): sub_FFF6EF1D */
bool sub_FFF6EBB6(undefined1 param_1)
{
 bool bVar1;
 sub_FFF35CF7();
 bVar1 = DAT_0001277a == '\0';
 if (bVar1) {
  DAT_0001277a = '\x02';
  DAT_00012780 = param_1;
 }
 sub_FFF35D14();
 return !bVar1;
}

/* @@ 0xFFF6EBE2 sub_FFF6EBE2 | 14B | ghidra | callers(1): sub_FFF6F26B */
bool sub_FFF6EBE2(void)
{
 return (DAT_000026a0 & 0x80) != 0;
}

/* @@ 0xFFF6EBF0 sub_FFF6EBF0 | 10B | ghidra | callers(1): sub_FFF6EF1D */
void sub_FFF6EBF0(void)
{
 DAT_0001277d = 1;
 return;
}

/* @@ 0xFFF6EBFA sub_FFF6EBFA | 11B | ghidra | callers(1): sub_FFF6357E */
void sub_FFF6EBFA(void)
{
 DAT_00002754 = 1;
 sub_FFF6EC13();
 return;
}

/* @@ 0xFFF6EC05 sub_FFF6EC05 | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined4 * sub_FFF6EC05(void)
{
 return &DAT_00002754;
}

/* @@ 0xFFF6EC0C sub_FFF6EC0C | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined * sub_FFF6EC0C(void)
{
 return &DAT_00002718;
}

/* @@ 0xFFF6EC13 sub_FFF6EC13 | 85B | ghidra | callers(2): sub_FFF5F2D9, sub_FFF6EBFA */
void sub_FFF6EC13(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00002754 = 1;
 DAT_00002738 = 0;
 DAT_0000273c = 0x40;
 DAT_00002740 = 0;
 DAT_00002744 = 3;
 DAT_00002748 = 0xffffffff;
 DAT_0000274c = 0;
 DAT_00002750 = 0x6060;
 DAT_0001277f = 0;
 DAT_00002794 = 0xffffffff;
 puVar1 = &DAT_000026d0;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_000026d8;
 for (iVar2 = 0x40; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6EC68 sub_FFF6EC68 | 36B | ghidra | callers(2): sub_FFF6357E, sub_FFF6E59C */
void sub_FFF6EC68(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 _DAT_000026d0 = _DAT_07003d80;
 DAT_000026d4 = _DAT_07003d84;
 puVar1 = &DAT_000026d8;
 puVar2 = &DAT_07003d88;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF6EC8C sub_FFF6EC8C | 121B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6EC8C(void)
{
 DAT_00012785 = 0;
 DAT_00012786 = 0;
 _DAT_000027e4 = 0xff00;
 DAT_000027e0 = 0;
 DAT_00012784 = 0;
 sub_FFF6F152();
 sub_FFF35094();
 DAT_00012793 = 0;
 DAT_00012794 = 0;
 DAT_0001278f = 0;
 DAT_00012790 = 0;
 DAT_00012791 = 0;
 DAT_00012792 = 0;
 DAT_00012783 = 0;
 DAT_0001278e = 0;
 DAT_00012795 = 0;
 return;
}

/* @@ 0xFFF6ED05 sub_FFF6ED05 | 536B | ghidra | callers(1): sub_FFF6EF1D */
void sub_FFF6ED05(void)
{
 char cVar2;
 int iVar1;
 bool bVar3;
 byte bVar4;
 if (DAT_0000c3ed != '\x01') {
  DAT_00012785 = 0;
  return;
 }
 sub_FFF3E934();
 sub_FFF3EA12();
 if (DAT_00012785 == '\0') {
  DAT_00012785 = '\x01';
  DAT_00012784 = '\0';
  DAT_00012786 = '\0';
  sub_FFF6F152();
 }
 cVar2 = sub_FFF65155();
 if ((cVar2 != '\0') &&
  (((iVar1 = sub_FFF6631E(), iVar1 != 0 || (DAT_000036f0 != 0)) && (DAT_00012784 != '\x01')))) {
  if (DAT_00012786 != '\0') {
   sub_FFF6F470();
  }
  sub_FFF6F152();
  sub_FFF6F2A7();
  sub_FFF6F1A8();
  sub_FFF6F2B1();
  sub_FFF6F46E();
  DAT_00012784 = '\x01';
  DAT_0000da6c = 0;
  DAT_00003710 = 0;
 }
 if (DAT_00012784 == '\x01') {
  cVar2 = sub_FFF65155();
  if ((cVar2 == '\0') || ((iVar1 = sub_FFF6631E(), iVar1 == 0 && (DAT_000036f0 == 0)))) {
   DAT_00012795 = 0;
   DAT_00012784 = 2;
   return;
  }
  DAT_0000da6c = 0;
  DAT_00003710 = 0;
  return;
 }
 if (DAT_00012784 == '\x02') {
  iVar1 = sub_FFF6F1C6();
  if ((iVar1 == 0) && (bVar3 = sub_FFF6F298(), !bVar3)) {
   iVar1 = sub_FFF6F186();
   if (iVar1 == 0) {
    return;
   }
   DAT_0000da6c = 0;
   sub_FFF6F152();
   sub_FFF3509F();
   sub_FFF4A606();
   sub_FFF6F2A7();
   DAT_00012784 = 3;
   DAT_0000da3d._1_1_ = 0;
   return;
  }
 }
 else if (DAT_00012784 == '\x03') {
  iVar1 = sub_FFF6F1C6();
  if (iVar1 == 0) {
   iVar1 = sub_FFF6F186();
   if (iVar1 == 0) {
    DAT_00012784 = 2;
    DAT_00012795 = 0;
    return;
   }
   if (0x39 < (byte)DAT_0000da3d) {
    sub_FFF6F2CF();
    DAT_00012784 = '\x04';
   }
   DAT_0000da6c = 0;
   return;
  }
 }
 else {
  if (DAT_00012784 == '\x04') {
   iVar1 = sub_FFF6F1C6();
   if (iVar1 == 0) {
    iVar1 = sub_FFF6F186();
    if (iVar1 == 0) {
     if ((DAT_000027e4 == '\b') && (bVar3 = sub_FFF44751(), !bVar3)) {
      return;
     }
     DAT_0000da6c = 0;
     DAT_00012784 = 5;
     return;
    }
    bVar4 = sub_FFF0E479(DAT_0000d5c5 & 0xf);
    if (3 < bVar4) {
     DAT_0000da6c = 0;
     return;
    }
    if ((DAT_0000d5a8 & 0x40) != 0) {
     DAT_00003710 = 0;
    }
    if (DAT_00003710 < 6000) {
     DAT_0000da6c = 0;
     return;
    }
    sub_FFF6F470();
    sub_FFF6F164();
    DAT_0000da6c = 0;
    return;
   }
  }
  else {
   if (DAT_00012784 != '\x05') {
    return;
   }
   iVar1 = sub_FFF6F1C6();
   if (iVar1 == 0) {
    iVar1 = sub_FFF6F186();
    if (iVar1 != 0) {
     DAT_0000da6c = 0;
     DAT_00012784 = 4;
     return;
    }
    if (DAT_0000da6c < 0x15) {
     return;
    }
    sub_FFF6F470();
    DAT_00012784 = 2;
    return;
   }
  }
  sub_FFF6F470();
 }
 sub_FFF6F164();
 return;
}

/* @@ 0xFFF6EF1D sub_FFF6EF1D | 565B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF6EF1D(void)
{
 int iVar1;
 uint uVar2;
 char cVar3;
 bool bVar4;
 char cVar5;
 char cVar6;
 char local_c [4];
 if ((DAT_00011a24 == '\x04') || (DAT_00011a24 == '\x03')) {
  cVar5 = '\x01';
 }
 else {
  cVar5 = '\0';
 }
 sub_FFF6ED05();
 iVar1 = sub_FFF6EB38(local_c);
 if (iVar1 == 0) {
  if (DAT_0001278e == '\x03') {
   DAT_0001278e = '\0';
  }
  goto LAB_fff6efd8;
 }
 if (iVar1 != -1) goto LAB_fff6efd8;
 cVar6 = '\0';
 if ((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) {
  if (local_c[0] == '\x01') {
   sub_FFF6593C(3);
  }
  else if (local_c[0] == '\x02') {
   if (DAT_0001278e == '\0') {
    sub_FFF6593C(7);
   }
   cVar6 = '\x01';
  }
  else {
   if (local_c[0] == '\x03') {
    uVar2 = 3;
   }
   else {
    if (local_c[0] != '\x04') goto LAB_fff6efc5;
    uVar2 = 0xb;
   }
   sub_FFF6593C(uVar2);
   DAT_00012783 = '\x01';
  }
LAB_fff6efc5:
  if (local_c[0] != '\x02') {
   sub_FFF6F249();
   cVar3 = '\0';
   goto LAB_fff6efcd;
  }
 }
 else {
  sub_FFF6593C(3);
  sub_FFF6F249();
  cVar3 = '\x01';
LAB_fff6efcd:
  sub_FFF6F253(cVar3);
 }
 DAT_0001278e = cVar6;
LAB_fff6efd8:
 if (DAT_0000c3ed != DAT_0001278f) {
  if (DAT_0000c3ed == '\0') {
   sub_FFF6F249();
   sub_FFF6F253('\x01');
  }
  DAT_0001278f = DAT_0000c3ed;
 }
 if (cVar5 != DAT_00012790) {
  if (cVar5 == '\0') {
   sub_FFF6F249();
   sub_FFF6F253('\x01');
  }
  DAT_00012790 = cVar5;
 }
 if ((DAT_0001161e != '\0') && (DAT_0001161e = '\0', DAT_0001278e == '\x01')) {
  DAT_0001278e = '\x02';
 }
 if (((cVar5 == '\0') || (DAT_00012783 != '\0')) || (DAT_0001278e == '\x01')) {
  DAT_00012794 = DAT_00012793;
 }
 if ((cVar5 == '\0') || (DAT_00011a26 != '\0')) {
  DAT_00012783 = '\0';
  DAT_0001278e = '\0';
 }
 else if ((((uint)DAT_00012793 != (uint)DAT_00012794) && (DAT_0000c3ed != '\0')) &&
     (bVar4 = sub_FFF6EB6C(&DAT_000027e8 + (uint)DAT_00012794 * 0x40,DAT_0000c338 * 5,
                DAT_0000c3ef,DAT_0000c3f0), !bVar4)) {
  DAT_00012794 = DAT_00012794 + 1;
  if (9 < DAT_00012794) {
   DAT_00012794 = 0;
  }
  if (DAT_0001278e == '\x02') {
   DAT_0001278e = '\x03';
  }
 }
 if ((DAT_00012791 != '\0') &&
  ((((DAT_00012784 == '\0' || (DAT_00012785 == '\0')) && (DAT_00012793 == DAT_00012794)) &&
   (bVar4 = sub_FFF6EBB6(DAT_00012791 == '\x02'), !bVar4)))) {
  DAT_00012791 = '\0';
 }
 if ((DAT_00012792 != '\0') && (DAT_00012793 == DAT_00012794)) {
  DAT_00012792 = '\0';
  sub_FFF6EBF0();
 }
 return;
}

/* @@ 0xFFF6F152 sub_FFF6F152 | 18B | ghidra | callers(2): sub_FFF6EC8C, sub_FFF6ED05 */
void sub_FFF6F152(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff87d50;
 puVar1 = &DAT_000027a0;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF6F164 sub_FFF6F164 | 15B | ghidra | callers(2): sub_FFF6ED05, sub_FFF6F173 */
void sub_FFF6F164(void)
{
 sub_FFF6F253('\0');
 DAT_00012784 = 0;
 return;
}

/* @@ 0xFFF6F173 sub_FFF6F173 | 19B | ghidra | callers(18): sub_FFF222FA, sub_FFF2237E, sub_FFF2A90F, sub_FFF2A9CC, sub_FFF2AB96 */
void sub_FFF6F173(void)
{
 if ((DAT_00012784 == '\x04') || (DAT_00012784 == '\x05')) {
  sub_FFF6F470();
 }
 sub_FFF6F164();
 return;
}

/* @@ 0xFFF6F186 sub_FFF6F186 | 34B | ghidra | callers(1): sub_FFF6ED05 */
undefined4 sub_FFF6F186(void)
{
 char cVar2;
 int iVar1;
 if (((DAT_0000d5b1 == '\0') || (cVar2 = sub_FFF4382A('\x01'), cVar2 != '\0')) ||
  (iVar1 = sub_FFF36DD6(), iVar1 != 0)) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF6F1A8 sub_FFF6F1A8 | 30B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF6F1A8(void)
{
 DAT_000027e0 = DAT_0000d3bf;
 DAT_000027e5 = 0;
 DAT_000027e4 = DAT_0000d5f2 & 0xf;
 return;
}

/* @@ 0xFFF6F1C6 sub_FFF6F1C6 | 131B | ghidra | callers(1): sub_FFF6ED05 */
undefined4 sub_FFF6F1C6(void)
{
 int iVar1;
 byte bVar3;
 char cVar4;
 undefined4 uVar2;
 undefined *puVar5;
 uint uVar6;
 uint uVar7;
 iVar1 = sub_FFF36DD6();
 if (iVar1 == 1) {
  bVar3 = sub_FFF36DC8();
  if (bVar3 != 1) {
   uVar7 = 8;
   uVar6 = DAT_0000d063;
   goto LAB_fff6f204;
  }
  uVar6 = DAT_0000d40c;
  bVar3 = DAT_0000d410;
 }
 else {
  uVar6 = DAT_0000d3bf;
  bVar3 = DAT_0000d5f2;
 }
 uVar7 = bVar3 & 0xf;
LAB_fff6f204:
 puVar5 = (undefined *)(uVar6 - DAT_000027e0);
 if (uVar6 < DAT_000027e0) {
  puVar5 = (undefined *)-(int)puVar5;
 }
 if ((&DAT_00001388 <= puVar5) ||
  (((DAT_000027e4 != uVar7 &&
   ((cVar4 = sub_FFF0E479((uint)DAT_000027e4), cVar4 != '\x01' ||
    (cVar4 = sub_FFF0E479(uVar7), cVar4 != '\x01')))) || (uVar2 = 0, DAT_000027e5 != '\0')))) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF6F249 sub_FFF6F249 | 10B | ghidra | callers(9): sub_FFF0C1C0, sub_FFF0C2E8, sub_FFF0C3B9, sub_FFF0D799, sub_FFF0D83B */
void sub_FFF6F249(void)
{
 DAT_000027e5 = 1;
 return;
}

/* @@ 0xFFF6F253 sub_FFF6F253 | 24B | ghidra | callers(10): sub_FFF0C1C0, sub_FFF0C2E8, sub_FFF0C3B9, sub_FFF0D799, sub_FFF0D83B */
void sub_FFF6F253(char param_1)
{
 if (param_1 != '\0') {
  DAT_00012791 = 2;
  return;
 }
 if (DAT_00012791 == '\0') {
  DAT_00012791 = '\x01';
 }
 return;
}

/* @@ 0xFFF6F26B sub_FFF6F26B | 35B | ghidra | callers(2): sub_FFF0C94B, sub_FFF6A2BA */
undefined4 sub_FFF6F26B(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_00012793 != DAT_00012794) || (bVar1 = sub_FFF6EBE2(), bVar1)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF6F28E sub_FFF6F28E | 10B | ghidra | callers(2): sub_FFF1CC36, sub_FFF29139 */
void sub_FFF6F28E(void)
{
 DAT_00012792 = 1;
 return;
}

/* @@ 0xFFF6F298 sub_FFF6F298 | 15B | ghidra | callers(1): sub_FFF6ED05 */
bool sub_FFF6F298(void)
{
 return 99 < DAT_0000da6c;
}

/* @@ 0xFFF6F2A7 sub_FFF6F2A7 | 10B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF6F2A7(void)
{
 sub_FFF665AA(&DAT_00012787);
 return;
}

/* @@ 0xFFF6F2B1 sub_FFF6F2B1 | 91B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF6F2B1(void)
{
 DAT_000027a0 = 1;
 sub_FFF6F2F3();
 sub_FFF6F30A();
 sub_FFF6F322();
 sub_FFF6F33D();
 sub_FFF6F34E();
 sub_FFF6F374();
 sub_FFF6F3AD();
 return;
}

/* @@ 0xFFF6F2CF sub_FFF6F2CF | 105B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF6F2CF(void)
{
 DAT_00012786 = 1;
 DAT_000027a0 = 0;
 sub_FFF6F2F3();
 sub_FFF6F30A();
 sub_FFF6F322();
 sub_FFF6F33D();
 sub_FFF6F374();
 sub_FFF6F3EA();
 return;
}

/* @@ 0xFFF6F2F3 sub_FFF6F2F3 | 23B | ghidra | callers(2): sub_FFF6F2B1, sub_FFF6F2CF */
void sub_FFF6F2F3(void)
{
 DAT_000027a3 = DAT_00012787;
 DAT_000027a2 = DAT_00012788;
 DAT_000027a1 = DAT_00012789;
 return;
}

/* @@ 0xFFF6F30A sub_FFF6F30A | 24B | ghidra | callers(2): sub_FFF6F2B1, sub_FFF6F2CF */
void sub_FFF6F30A(void)
{
 DAT_000027a4 = DAT_0001278b;
 DAT_000027a5 = DAT_0001278c;
 DAT_000027a6 = DAT_0001278d;
 return;
}

/* @@ 0xFFF6F322 sub_FFF6F322 | 27B | ghidra | callers(2): sub_FFF6F2B1, sub_FFF6F2CF */
void sub_FFF6F322(void)
{
 DAT_000027a7 = DAT_0000d5c5 & 0xf;
 if ((DAT_0000d5c6 & 0x80) != 0) {
  DAT_000027a7 = DAT_000027a7 | 0x80;
 }
 return;
}

/* @@ 0xFFF6F33D sub_FFF6F33D | 17B | ghidra | callers(2): sub_FFF6F2B1, sub_FFF6F2CF */
void sub_FFF6F33D(void)
{
 DAT_000027a8 = DAT_0000d5c1;
 return;
}

/* @@ 0xFFF6F34E sub_FFF6F34E | 25B | ghidra | callers(1): sub_FFF6F2B1 */
void sub_FFF6F34E(void)
{
 DAT_000027ac = (char)(((uint)DAT_0000d5bc * 100) / 0xff);
 return;
}

/* @@ 0xFFF6F367 sub_FFF6F367 | 13B | ghidra | callers(1): sub_FFF6F470 */
void sub_FFF6F367(void)
{
 DAT_000027ad = sub_FFF3511B();
 return;
}

/* @@ 0xFFF6F374 sub_FFF6F374 | 57B | ghidra | callers(2): sub_FFF6F2B1, sub_FFF6F2CF */
void sub_FFF6F374(void)
{
 bool bVar1;
 bVar1 = sub_FFF54DC9();
 if (bVar1) {
  bVar1 = sub_FFF54E36();
  sub_FFF54DF9(&DAT_000027ae,bVar1);
  sub_FFF54E12(&DAT_000027b2,bVar1);
  DAT_000027b8 = sub_FFF54E2B(bVar1);
 }
 return;
}

/* @@ 0xFFF6F3AD sub_FFF6F3AD | 61B | ghidra | callers(0):  */
void sub_FFF6F3AD(void)
{
 bool bVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 if ((DAT_0000d5c5 & 0xf) == 8) {
  bVar2 = sub_FFF57AA5(&DAT_00011694);
  if (!bVar2) {
   puVar1 = &DAT_000027bc;
   puVar3 = &DAT_00011694;
   for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
  }
  puVar1 = &DAT_000027c4;
  puVar3 = &DAT_0001168c;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 return;
}

/* @@ 0xFFF6F3EA sub_FFF6F3EA | 69B | ghidra | callers(0):  */
void sub_FFF6F3EA(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 if ((DAT_0000d5c5 & 0xf) == 8) {
  puVar1 = &DAT_000027bc;
  if ((DAT_0000e9e4 & 0x40) == 0) {
   puVar2 = &DAT_0000ea08;
   for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
  }
  else {
   puVar2 = &DAT_0000ea00;
   for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
  }
  puVar1 = &DAT_000027cc;
  puVar2 = &DAT_0000e9f4;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
 }
 return;
}

/* @@ 0xFFF6F42F sub_FFF6F42F | 63B | ghidra | callers(1): sub_FFF6F470 */
void sub_FFF6F42F(void)
{
 char cVar2;
 undefined4 *puVar1;
 if ((DAT_0000d5c5 & 0xf) == 8) {
  sub_FFF4A613();
  cVar2 = sub_FFF4A61D();
  if (cVar2 != '\0') {
   puVar1 = (undefined4 *)sub_FFF4A626();
   DAT_000027d4 = *puVar1;
   puVar1 = (undefined4 *)sub_FFF4A62D();
   DAT_000027d8 = *puVar1;
   DAT_000027dc = sub_FFF4A634();
  }
 }
 return;
}

/* @@ 0xFFF6F46E sub_FFF6F46E | 2B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF6F46E(void)
{
 sub_FFF6F4C3();
 return;
}

/* @@ 0xFFF6F470 sub_FFF6F470 | 28B | ghidra | callers(3): sub_FFF6ED05, sub_FFF6F173, sub_FFF6F48C */
void sub_FFF6F470(void)
{
 sub_FFF6F367();
 sub_FFF6F42F();
 DAT_00012786 = 0;
 sub_FFF6F4C3();
 DAT_00012795 = 0;
 return;
}

/* @@ 0xFFF6F48C sub_FFF6F48C | 55B | ghidra | callers(2): sub_FFF44187, sub_FFF44226 */
void sub_FFF6F48C(void)
{
 int iVar1;
 if (((DAT_00012784 == '\x04') || (DAT_00012784 == '\x05')) && (DAT_00012795 != '\0')) {
  sub_FFF6F470();
  DAT_00012784 = '\x02';
 }
 iVar1 = sub_FFF36DD6();
 DAT_00012795 = iVar1 == 0;
 return;
}

/* @@ 0xFFF6F4C3 sub_FFF6F4C3 | 88B | ghidra | callers(2): sub_FFF6F46E, sub_FFF6F470 */
void sub_FFF6F4C3(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 uVar4 = (uint)DAT_00012793;
 if (9 < uVar4) {
  uVar4 = 0;
 }
 puVar1 = &DAT_000027e8 + uVar4 * 0x40;
 puVar2 = &DAT_000027a0;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 uVar4 = uVar4 + 1 & 0xff;
 if (9 < uVar4) {
  uVar4 = 0;
 }
 if ((uVar4 == DAT_00012794) && (DAT_00012794 = DAT_00012794 + 1, 9 < DAT_00012794)) {
  DAT_00012794 = 0;
 }
 DAT_00012793 = (char)uVar4;
 return;
}

/* @@ 0xFFF6F51B sub_FFF6F51B | 120B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6F51B(void)
{
 DAT_00012796 = 0;
 DAT_00012798 = 0;
 DAT_00012797 = 0;
 DAT_00012b9b = 0;
 DAT_00002bb0 = 0xffffffff;
 DAT_00002bb4 = 0;
 DAT_00012b9c = 0;
 DAT_00002bb8 = 0xffffffff;
 DAT_00002bbc = 0;
 DAT_00012799 = 0;
 DAT_0001279a = 0;
 DAT_00002a68 = DAT_00002a68 & 0x1f;
 DAT_000088e8 = 0;
 return;
}

/* @@ 0xFFF6F593 sub_FFF6F593 | 165B | ghidra | callers(1): sub_FFF430BC */
char sub_FFF6F593(void)
{
 int iVar1;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 uVar2;
 undefined4 extraout_R2_01;
 undefined4 extraout_R2_02;
 uint uVar3;
 char local_c [4];
 iVar1 = sub_FFF6DDD7();
 if (DAT_0001279a != '\0') {
  return DAT_0001279a;
 }
 if ((((iVar1 == 0) && ((DAT_00002a68 & 0x80) == 0)) && (DAT_00012796 < '\x01')) &&
  (DAT_00012799 == '\0')) {
  return '\0';
 }
 uVar3 = 0;
 local_c[0] = '\0';
 sub_FFF6F6F8();
 if (DAT_00012796 < '\x01') goto LAB_fff6f619;
 uVar2 = extraout_R2;
 if (DAT_00012796 == '\x01') {
  if (DAT_00012798 < 2) {
   uVar3 = sub_FFF6F81B();
   uVar2 = extraout_R2_00;
  }
  if (uVar3 == 0) {
   uVar3 = sub_FFF6F9FF(local_c);
   uVar2 = extraout_R2_01;
   goto LAB_fff6f60c;
  }
 }
 else {
  if (DAT_00012796 == '\x02') {
   uVar3 = sub_FFF6FC00('\0');
   uVar2 = extraout_R2_02;
  }
LAB_fff6f60c:
  if ((uVar3 == 0) && (local_c[0] != '\0')) goto LAB_fff6f619;
 }
 sub_FFF6FD3E((char)uVar3,uVar2);
LAB_fff6f619:
 sub_FFF6F7EF();
 if (DAT_00012799 != '\0') {
  DAT_00012799 = '\0';
  DAT_0001279a = '\x01';
  sub_FFF6FC00('\0');
 }
 return DAT_0001279a;
}

/* @@ 0xFFF6F638 sub_FFF6F638 | 192B | ghidra | callers(1): sub_FFF6F6F8 */
void sub_FFF6F638(uint param_1,uint param_2)
{
 uint uVar1;
 undefined *puVar2;
 uint uVar3;
 uVar1 = param_1 & 0xff;
 uVar3 = *(uint *)((&PTR_DAT_fff87d90)[uVar1 * 7] + 4);
 if (((uVar3 != 0xffffffff) || (*(int *)((&PTR_DAT_fff87d94)[uVar1 * 7] + 4) != -1)) &&
  (*(&PTR_DAT_fff87d98)[uVar1 * 7] == '\0')) {
  if ((uVar3 == 0xffffffff) || (uVar3 <= param_2)) {
   uVar3 = 0;
   puVar2 = (&PTR_DAT_fff87d94)[uVar1 * 7];
   while( true ) {
    uVar3 = uVar3 & 0xff;
    if ((*(int *)(puVar2 + uVar3 * 8 + 4) == -1) || (7 < uVar3)) break;
    if (*(uint *)(puVar2 + uVar3 * 8 + 4) < param_2) {
     if (uVar3 == 0) {
      *(uint *)(&PTR_DAT_fff87da0)[uVar1 * 7] = param_2;
     }
     else {
      *(uint *)(&PTR_DAT_fff87da0)[uVar1 * 7] = *(uint *)(puVar2 + (uVar3 - 1) * 8 + 4);
     }
     puVar2 = (&PTR_DAT_fff87d94)[uVar1 * 7];
    }
    uVar3 = uVar3 + 1;
   }
   if (((uVar3 != 8) || (param_2 <= *(uint *)(puVar2 + 4))) ||
    ((param_2 <= *(uint *)(puVar2 + 0x3c) && (0xe0f < *(int *)(puVar2 + 0x3c) - param_2))))
   goto LAB_fff6f6ce;
  }
  else {
   *(undefined4 *)(&PTR_DAT_fff87da0)[uVar1 * 7] = 0;
  }
  *(&PTR_DAT_fff87d98)[uVar1 * 7] = 1;
 }
LAB_fff6f6ce:
 if (((*(&PTR_DAT_fff87d98)[uVar1 * 7] == '\x01') &&
   (param_2 < *(uint *)(&PTR_DAT_fff87da0)[uVar1 * 7])) && (1 < DAT_00012798)) {
  (*(code *)(&PTR_sub_FFF6E39C_fff87da4)[uVar1 * 7])((&PTR_DAT_fff87d9c)[uVar1 * 7],2);
 }
 return;
}

