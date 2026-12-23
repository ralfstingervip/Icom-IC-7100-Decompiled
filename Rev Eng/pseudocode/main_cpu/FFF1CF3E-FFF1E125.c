/* @@ 0xFFF1CF3E sub_FFF1CF3E | 1038B | ghidra | callers(5): sub_FFF1B612, sub_FFF1D432, sub_FFF243AA, sub_FFF244AA, sub_FFF24545 */
void sub_FFF1CF3E(char param_1)
{
 byte bVar1;
 ushort uVar2;
 uint uVar3;
 undefined *puVar4;
 int iVar5;
 uVar3 = sub_FFF1CD23(param_1);
 if (DAT_0000d612 == '\0') {
  DAT_0000d610 = DAT_0000d610 & 0x7f;
 }
 sub_FFF1D47D(uVar3);
 _DAT_0000078c = _DAT_0000078c & 0xfffe;
 if ((uint)_DAT_0000078c != (uint)_DAT_0000079c) {
  sub_FFF36573((uint)_DAT_0000078c);
 }
 DAT_000880c4 = 0;
 bVar1 = DAT_0008721a;
 DAT_0008721a = bVar1 & 0x7f;
 bVar1 = DAT_0008721a;
 DAT_0008721a = bVar1 & 0xbf;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xfd;
 DAT_00088242 = 0;
 SCI0_BASE = 0;
 bVar1 = DAT_000870d7;
 DAT_000870d7 = bVar1 & 0xfe;
 bVar1 = DAT_000870d6;
 DAT_000870d6 = bVar1 & 0xfe;
 bVar1 = DAT_000870d8;
 DAT_000870d8 = bVar1 & 0xfe;
 bVar1 = DAT_000870d9;
 DAT_000870d9 = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xf7;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xfb;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xef;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xdf;
 DAT_0008824a = 0;
 bVar1 = DAT_000870db;
 DAT_000870db = bVar1 & 0xfe;
 bVar1 = DAT_000870da;
 DAT_000870da = bVar1 & 0xfe;
 bVar1 = DAT_000870dc;
 DAT_000870dc = bVar1 & 0xfe;
 bVar1 = DAT_000870dd;
 DAT_000870dd = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0x7f;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xbf;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 & 0xfe;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 & 0xfd;
 DAT_00088252 = 0;
 bVar1 = DAT_000870df;
 DAT_000870df = bVar1 & 0xfe;
 bVar1 = DAT_000870de;
 DAT_000870de = bVar1 & 0xfe;
 bVar1 = DAT_000870e0;
 DAT_000870e0 = bVar1 & 0xfe;
 bVar1 = DAT_000870e1;
 DAT_000870e1 = bVar1 & 0xfe;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xf7;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xfb;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xef;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xdf;
 DAT_0008826a = 0;
 bVar1 = DAT_000870eb;
 DAT_000870eb = bVar1 & 0xfe;
 bVar1 = DAT_000870ea;
 DAT_000870ea = bVar1 & 0xfe;
 bVar1 = DAT_000870ec;
 DAT_000870ec = bVar1 & 0xfe;
 bVar1 = DAT_000870ed;
 DAT_000870ed = bVar1 & 0xfe;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0x7f;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xbf;
 bVar1 = DAT_0008721e;
 DAT_0008721e = bVar1 & 0xfe;
 bVar1 = DAT_0008721e;
 DAT_0008721e = bVar1 & 0xfd;
 DAT_00088272 = 0;
 bVar1 = DAT_000870ef;
 DAT_000870ef = bVar1 & 0xfe;
 bVar1 = DAT_000870ee;
 DAT_000870ee = bVar1 & 0xfe;
 bVar1 = DAT_000870f0;
 DAT_000870f0 = bVar1 & 0xfe;
 bVar1 = DAT_000870f1;
 DAT_000870f1 = bVar1 & 0xfe;
 bVar1 = DAT_00088300;
 DAT_00088300 = bVar1 & 0x7f;
 bVar1 = DAT_00088320;
 DAT_00088320 = bVar1 & 0x7f;
 DAT_00088100 = 0;
 DAT_00088170 = 0;
 DAT_00088114 = 0;
 DAT_00088124 = 0;
 DAT_00088134 = 0;
 DAT_00088144 = 0;
 DAT_00088154 = 0;
 DAT_00088164 = 0;
 DAT_00088184 = 0;
 DAT_00088194 = 0;
 DAT_000881a4 = 0;
 DAT_000881b4 = 0;
 DAT_000881c4 = 0;
 DAT_000881d4 = 0;
 bVar1 = DAT_00088050;
 DAT_00088050 = bVar1 & 0xdf;
 bVar1 = DAT_00088070;
 DAT_00088070 = bVar1 & 0xdf;
 bVar1 = DAT_00088090;
 DAT_00088090 = bVar1 & 0xdf;
 bVar1 = DAT_000880b0;
 DAT_000880b0 = bVar1 & 0xdf;
 sub_FFF39438();
 iVar5 = 10;
 do {
  sub_FFF024A2(200);
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 sub_FFF1C961(DAT_0000d612);
 do {
  DAT_0000aaf8 = '\x02';
  DAT_0008000c = 0xcf00;
  do {
   puVar4 = &DAT_0000891c;
   do {
    bVar1 = DAT_0008c041;
    if ((bVar1 & 1) == 0) break;
    puVar4 = puVar4 + -1;
   } while (puVar4 != (undefined *)0x0);
  } while (puVar4 != (undefined *)0x0);
  DAT_0000aafa = '\x01';
  sub_FFF06C47(DAT_0000c31c);
  bVar1 = DAT_0008c109;
  DAT_0008c109 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 & 0xfe;
  bVar1 = DAT_0008c300;
  DAT_0008c300 = bVar1 & 0xfe;
  uVar2 = DAT_0008c340;
  DAT_0008c340 = uVar2 | 1;
  bVar1 = DAT_00087320;
  DAT_00087320 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_0008c320;
  DAT_0008c320 = bVar1 & 0xf3;
  bVar1 = DAT_0008c061;
  DAT_0008c061 = bVar1 | 1;
  do {
   bVar1 = DAT_0008c061;
  } while ((bVar1 & 1) == 0);
  bVar1 = DAT_00087040;
  DAT_00087040 = bVar1 & 0xfe;
  bVar1 = DAT_0008c300;
  DAT_0008c300 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 | 1;
  bVar1 = DAT_0008c109;
  DAT_0008c109 = bVar1 | 2;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 & 0xfd;
  bVar1 = DAT_0008c301;
  DAT_0008c301 = bVar1 & 0xfe;
  uVar2 = DAT_0008c340;
  DAT_0008c340 = uVar2 | 2;
  bVar1 = DAT_00087321;
  DAT_00087321 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_0008c321;
  DAT_0008c321 = bVar1 | 0xc;
  bVar1 = DAT_0008c061;
  DAT_0008c061 = bVar1 | 2;
  do {
   bVar1 = DAT_0008c061;
  } while ((bVar1 & 2) == 0);
  bVar1 = DAT_00087041;
  DAT_00087041 = bVar1 & 0xfe;
  bVar1 = DAT_0008c301;
  DAT_0008c301 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 | 2;
  bVar1 = DAT_0008c109;
  DAT_0008c109 = bVar1 | 4;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 & 0xfb;
  bVar1 = DAT_0008c302;
  DAT_0008c302 = bVar1 & 0xfe;
  uVar2 = DAT_0008c340;
  DAT_0008c340 = uVar2 | 4;
  bVar1 = DAT_00087322;
  DAT_00087322 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_0008c322;
  DAT_0008c322 = bVar1 & 0xf3 | 4;
  bVar1 = DAT_0008c061;
  DAT_0008c061 = bVar1 | 4;
  do {
   bVar1 = DAT_0008c061;
  } while ((bVar1 & 4) == 0);
  bVar1 = DAT_00087042;
  DAT_00087042 = bVar1 & 0xfe;
  bVar1 = DAT_0008c302;
  DAT_0008c302 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 | 4;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0x7f;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0xbf;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 & 0xfe;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 & 0xfd;
  DAT_00088252 = 0;
  bVar1 = DAT_000870df;
  DAT_000870df = bVar1 & 0xfe;
  bVar1 = DAT_000870de;
  DAT_000870de = bVar1 & 0xfe;
  bVar1 = DAT_000870e0;
  DAT_000870e0 = bVar1 & 0xfe;
  bVar1 = DAT_000870e1;
  DAT_000870e1 = bVar1 & 0xfe;
  if (DAT_0000d612 != '\0') {
   bVar1 = DAT_00087208;
   DAT_00087208 = bVar1 & 0xef;
   bVar1 = DAT_0008c304;
   DAT_0008c304 = bVar1 & 0xfe;
   uVar2 = DAT_0008c340;
   DAT_0008c340 = uVar2 | 0x10;
   bVar1 = DAT_00087324;
   DAT_00087324 = bVar1 & 0xf8 | 3;
   bVar1 = DAT_0008c324;
   DAT_0008c324 = bVar1 & 0xf3 | 8;
   bVar1 = DAT_0008c063;
   DAT_0008c063 = bVar1 | 0x10;
   do {
    bVar1 = DAT_0008c063;
   } while ((bVar1 & 0x10) == 0);
   bVar1 = DAT_00087044;
   DAT_00087044 = bVar1 & 0xfe;
   bVar1 = DAT_0008c304;
   DAT_0008c304 = bVar1 | 1;
   bVar1 = DAT_00087208;
   DAT_00087208 = bVar1 | 0x10;
   bVar1 = DAT_0008c043;
   if ((bVar1 & 0x10) != 0) {
    DAT_0008c289 = 2;
    WDT_TCSR_WINA = 0xa5ff;
    WDT_TCSR_WINA = 0x5afe;
    WDT_RSTCSR_WINA = 0x5a5f;
    do {
          /* WARNING: Do nothing block with infinite loop */
    } while( true );
   }
  }
  if (DAT_0000aaf8 == '\x03') {
   DAT_0000da0c._0_1_ = 0;
   sub_FFF3FDAC();
  }
  do {
   if (DAT_0000aaf8 != '\x03') break;
   sub_FFF06F87();
   iVar5 = sub_FFF0C01C();
   if (iVar5 == 0) {
    if (DAT_00008a39 != '\0') {
     DAT_00008a39 = '\0';
     DAT_0000aafa = '\0';
     break;
    }
    if (200 < DAT_0000da0c._0_1_) {
     bVar1 = DAT_00088100;
     DAT_00088100 = bVar1 & 0xfd;
     DAT_00088124 = 0;
     break;
    }
   }
  } while (DAT_0000aafa != '\0');
  bVar1 = DAT_0008c300;
  DAT_0008c300 = bVar1 & 0xfe;
  bVar1 = DAT_0008c301;
  DAT_0008c301 = bVar1 & 0xfe;
  bVar1 = DAT_0008c304;
  DAT_0008c304 = bVar1 & 0xfe;
  if (DAT_0000aafa == '\0') {
   sub_FFF06E2F();
   DAT_0000d5b9 = 1;
   return;
  }
 } while( true );
}

/* @@ 0xFFF1CF43 sub_FFF1CF43 | 1033B | ghidra | callers(0):  */
void sub_FFF1CF43(uint param_1)
{
 byte bVar1;
 ushort uVar2;
 undefined *puVar3;
 int iVar4;
 if (DAT_0000d612 == '\0') {
  DAT_0000d610 = DAT_0000d610 & 0x7f;
 }
 sub_FFF1D47D(param_1);
 _DAT_0000078c = _DAT_0000078c & 0xfffe;
 if ((uint)_DAT_0000078c != (uint)_DAT_0000079c) {
  sub_FFF36573((uint)_DAT_0000078c);
 }
 DAT_000880c4 = 0;
 bVar1 = DAT_0008721a;
 DAT_0008721a = bVar1 & 0x7f;
 bVar1 = DAT_0008721a;
 DAT_0008721a = bVar1 & 0xbf;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xfd;
 DAT_00088242 = 0;
 SCI0_BASE = 0;
 bVar1 = DAT_000870d7;
 DAT_000870d7 = bVar1 & 0xfe;
 bVar1 = DAT_000870d6;
 DAT_000870d6 = bVar1 & 0xfe;
 bVar1 = DAT_000870d8;
 DAT_000870d8 = bVar1 & 0xfe;
 bVar1 = DAT_000870d9;
 DAT_000870d9 = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xf7;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xfb;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xef;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xdf;
 DAT_0008824a = 0;
 bVar1 = DAT_000870db;
 DAT_000870db = bVar1 & 0xfe;
 bVar1 = DAT_000870da;
 DAT_000870da = bVar1 & 0xfe;
 bVar1 = DAT_000870dc;
 DAT_000870dc = bVar1 & 0xfe;
 bVar1 = DAT_000870dd;
 DAT_000870dd = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0x7f;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xbf;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 & 0xfe;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 & 0xfd;
 DAT_00088252 = 0;
 bVar1 = DAT_000870df;
 DAT_000870df = bVar1 & 0xfe;
 bVar1 = DAT_000870de;
 DAT_000870de = bVar1 & 0xfe;
 bVar1 = DAT_000870e0;
 DAT_000870e0 = bVar1 & 0xfe;
 bVar1 = DAT_000870e1;
 DAT_000870e1 = bVar1 & 0xfe;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xf7;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xfb;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xef;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xdf;
 DAT_0008826a = 0;
 bVar1 = DAT_000870eb;
 DAT_000870eb = bVar1 & 0xfe;
 bVar1 = DAT_000870ea;
 DAT_000870ea = bVar1 & 0xfe;
 bVar1 = DAT_000870ec;
 DAT_000870ec = bVar1 & 0xfe;
 bVar1 = DAT_000870ed;
 DAT_000870ed = bVar1 & 0xfe;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0x7f;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 & 0xbf;
 bVar1 = DAT_0008721e;
 DAT_0008721e = bVar1 & 0xfe;
 bVar1 = DAT_0008721e;
 DAT_0008721e = bVar1 & 0xfd;
 DAT_00088272 = 0;
 bVar1 = DAT_000870ef;
 DAT_000870ef = bVar1 & 0xfe;
 bVar1 = DAT_000870ee;
 DAT_000870ee = bVar1 & 0xfe;
 bVar1 = DAT_000870f0;
 DAT_000870f0 = bVar1 & 0xfe;
 bVar1 = DAT_000870f1;
 DAT_000870f1 = bVar1 & 0xfe;
 bVar1 = DAT_00088300;
 DAT_00088300 = bVar1 & 0x7f;
 bVar1 = DAT_00088320;
 DAT_00088320 = bVar1 & 0x7f;
 DAT_00088100 = 0;
 DAT_00088170 = 0;
 DAT_00088114 = 0;
 DAT_00088124 = 0;
 DAT_00088134 = 0;
 DAT_00088144 = 0;
 DAT_00088154 = 0;
 DAT_00088164 = 0;
 DAT_00088184 = 0;
 DAT_00088194 = 0;
 DAT_000881a4 = 0;
 DAT_000881b4 = 0;
 DAT_000881c4 = 0;
 DAT_000881d4 = 0;
 bVar1 = DAT_00088050;
 DAT_00088050 = bVar1 & 0xdf;
 bVar1 = DAT_00088070;
 DAT_00088070 = bVar1 & 0xdf;
 bVar1 = DAT_00088090;
 DAT_00088090 = bVar1 & 0xdf;
 bVar1 = DAT_000880b0;
 DAT_000880b0 = bVar1 & 0xdf;
 sub_FFF39438();
 iVar4 = 10;
 do {
  sub_FFF024A2(200);
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 sub_FFF1C961(DAT_0000d612);
 do {
  DAT_0000aaf8 = '\x02';
  DAT_0008000c = 0xcf00;
  do {
   puVar3 = &DAT_0000891c;
   do {
    bVar1 = DAT_0008c041;
    if ((bVar1 & 1) == 0) break;
    puVar3 = puVar3 + -1;
   } while (puVar3 != (undefined *)0x0);
  } while (puVar3 != (undefined *)0x0);
  DAT_0000aafa = '\x01';
  sub_FFF06C47(DAT_0000c31c);
  bVar1 = DAT_0008c109;
  DAT_0008c109 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 & 0xfe;
  bVar1 = DAT_0008c300;
  DAT_0008c300 = bVar1 & 0xfe;
  uVar2 = DAT_0008c340;
  DAT_0008c340 = uVar2 | 1;
  bVar1 = DAT_00087320;
  DAT_00087320 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_0008c320;
  DAT_0008c320 = bVar1 & 0xf3;
  bVar1 = DAT_0008c061;
  DAT_0008c061 = bVar1 | 1;
  do {
   bVar1 = DAT_0008c061;
  } while ((bVar1 & 1) == 0);
  bVar1 = DAT_00087040;
  DAT_00087040 = bVar1 & 0xfe;
  bVar1 = DAT_0008c300;
  DAT_0008c300 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 | 1;
  bVar1 = DAT_0008c109;
  DAT_0008c109 = bVar1 | 2;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 & 0xfd;
  bVar1 = DAT_0008c301;
  DAT_0008c301 = bVar1 & 0xfe;
  uVar2 = DAT_0008c340;
  DAT_0008c340 = uVar2 | 2;
  bVar1 = DAT_00087321;
  DAT_00087321 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_0008c321;
  DAT_0008c321 = bVar1 | 0xc;
  bVar1 = DAT_0008c061;
  DAT_0008c061 = bVar1 | 2;
  do {
   bVar1 = DAT_0008c061;
  } while ((bVar1 & 2) == 0);
  bVar1 = DAT_00087041;
  DAT_00087041 = bVar1 & 0xfe;
  bVar1 = DAT_0008c301;
  DAT_0008c301 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 | 2;
  bVar1 = DAT_0008c109;
  DAT_0008c109 = bVar1 | 4;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 & 0xfb;
  bVar1 = DAT_0008c302;
  DAT_0008c302 = bVar1 & 0xfe;
  uVar2 = DAT_0008c340;
  DAT_0008c340 = uVar2 | 4;
  bVar1 = DAT_00087322;
  DAT_00087322 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_0008c322;
  DAT_0008c322 = bVar1 & 0xf3 | 4;
  bVar1 = DAT_0008c061;
  DAT_0008c061 = bVar1 | 4;
  do {
   bVar1 = DAT_0008c061;
  } while ((bVar1 & 4) == 0);
  bVar1 = DAT_00087042;
  DAT_00087042 = bVar1 & 0xfe;
  bVar1 = DAT_0008c302;
  DAT_0008c302 = bVar1 | 1;
  bVar1 = DAT_00087208;
  DAT_00087208 = bVar1 | 4;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0x7f;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0xbf;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 & 0xfe;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 & 0xfd;
  DAT_00088252 = 0;
  bVar1 = DAT_000870df;
  DAT_000870df = bVar1 & 0xfe;
  bVar1 = DAT_000870de;
  DAT_000870de = bVar1 & 0xfe;
  bVar1 = DAT_000870e0;
  DAT_000870e0 = bVar1 & 0xfe;
  bVar1 = DAT_000870e1;
  DAT_000870e1 = bVar1 & 0xfe;
  if (DAT_0000d612 != '\0') {
   bVar1 = DAT_00087208;
   DAT_00087208 = bVar1 & 0xef;
   bVar1 = DAT_0008c304;
   DAT_0008c304 = bVar1 & 0xfe;
   uVar2 = DAT_0008c340;
   DAT_0008c340 = uVar2 | 0x10;
   bVar1 = DAT_00087324;
   DAT_00087324 = bVar1 & 0xf8 | 3;
   bVar1 = DAT_0008c324;
   DAT_0008c324 = bVar1 & 0xf3 | 8;
   bVar1 = DAT_0008c063;
   DAT_0008c063 = bVar1 | 0x10;
   do {
    bVar1 = DAT_0008c063;
   } while ((bVar1 & 0x10) == 0);
   bVar1 = DAT_00087044;
   DAT_00087044 = bVar1 & 0xfe;
   bVar1 = DAT_0008c304;
   DAT_0008c304 = bVar1 | 1;
   bVar1 = DAT_00087208;
   DAT_00087208 = bVar1 | 0x10;
   bVar1 = DAT_0008c043;
   if ((bVar1 & 0x10) != 0) {
    DAT_0008c289 = 2;
    WDT_TCSR_WINA = 0xa5ff;
    WDT_TCSR_WINA = 0x5afe;
    WDT_RSTCSR_WINA = 0x5a5f;
    do {
          /* WARNING: Do nothing block with infinite loop */
    } while( true );
   }
  }
  if (DAT_0000aaf8 == '\x03') {
   DAT_0000da0c._0_1_ = 0;
   sub_FFF3FDAC();
  }
  do {
   if (DAT_0000aaf8 != '\x03') break;
   sub_FFF06F87();
   iVar4 = sub_FFF0C01C();
   if (iVar4 == 0) {
    if (DAT_00008a39 != '\0') {
     DAT_00008a39 = '\0';
     DAT_0000aafa = '\0';
     break;
    }
    if (200 < DAT_0000da0c._0_1_) {
     bVar1 = DAT_00088100;
     DAT_00088100 = bVar1 & 0xfd;
     DAT_00088124 = 0;
     break;
    }
   }
  } while (DAT_0000aafa != '\0');
  bVar1 = DAT_0008c300;
  DAT_0008c300 = bVar1 & 0xfe;
  bVar1 = DAT_0008c301;
  DAT_0008c301 = bVar1 & 0xfe;
  bVar1 = DAT_0008c304;
  DAT_0008c304 = bVar1 & 0xfe;
  if (DAT_0000aafa == '\0') {
   sub_FFF06E2F();
   DAT_0000d5b9 = 1;
   return;
  }
 } while( true );
}

/* @@ 0xFFF1D34C isr_vec_064 | 57B | ghidra | callers(1): ? */
void isr_vec_064(void)
{
 byte bVar1;
 int iVar2;
 bVar1 = DAT_0008c300;
 DAT_0008c300 = bVar1 & 0xfe;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xfe;
 bVar1 = DAT_0008c043;
 if ((bVar1 & 0x10) != 0) {
  iVar2 = 0x6d150;
  do {
   bVar1 = DAT_0008c041;
   if ((bVar1 & 1) != 0) break;
   iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  DAT_0000aafa = iVar2 != 0;
 }
 return;
}

/* @@ 0xFFF1D385 sub_FFF1D385 | 68B | ghidra | callers(1): sub_FFF1B771 */
undefined4 sub_FFF1D385(void)
{
 byte bVar1;
 undefined4 in_R1;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xef;
 bVar1 = DAT_0008c304;
 DAT_0008c304 = bVar1 & 0xfe;
 bVar1 = DAT_00087324;
 DAT_00087324 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008c324;
 DAT_0008c324 = bVar1 & 0xf3;
 bVar1 = DAT_0008c063;
 DAT_0008c063 = bVar1 | 0x10;
 do {
  bVar1 = DAT_0008c063;
 } while ((bVar1 & 0x10) == 0);
 bVar1 = DAT_00087044;
 DAT_00087044 = bVar1 & 0xfe;
 bVar1 = DAT_0008c304;
 DAT_0008c304 = bVar1 | 1;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 | 0x10;
 return in_R1;
}

/* @@ 0xFFF1D3C9 sub_FFF1D3C9 | 10B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28FBC */
void sub_FFF1D3C9(void)
{
 byte bVar1;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xef;
 return;
}

/* @@ 0xFFF1D3D3 isr_vec_068 | 48B | ghidra | callers(1): ? */
void isr_vec_068(void)
{
 byte bVar1;
 bVar1 = DAT_0008c304;
 DAT_0008c304 = bVar1 & 0xfe;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xef;
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 & 0x7f;
 bVar1 = DAT_0008c011;
 DAT_0008c011 = bVar1 | 0x80;
 DAT_0008c289 = 2;
 WDT_TCSR_WINA = 0xa5ff;
 WDT_TCSR_WINA = 0x5afe;
 WDT_RSTCSR_WINA = 0x5a5f;
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0xFFF1D403 isr_vec_065 | 47B | ghidra | callers(1): ? */
void isr_vec_065(void)
{
 byte bVar1;
 bVar1 = DAT_0008c301;
 DAT_0008c301 = bVar1 & 0xfe;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xfd;
 if (DAT_0000d612 != '\0') {
  bVar1 = DAT_0008c026;
  DAT_0008c026 = bVar1 & 0xfb;
  return;
 }
 bVar1 = DAT_0008c041;
 if ((bVar1 & 2) == 0) {
  bVar1 = DAT_0008c026;
  DAT_0008c026 = bVar1 & 0xfb;
 }
 else {
  bVar1 = DAT_0008c026;
  DAT_0008c026 = bVar1 | 4;
 }
 return;
}

/* @@ 0xFFF1D432 sub_FFF1D432 | 35B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF1D432(void)
{
 int iVar1;
 if ((DAT_00008a3a == '\0') || (iVar1 = sub_FFF0C01C(), iVar1 != 0)) {
  return;
 }
 DAT_00008a3a = 0;
 sub_FFF1CF3E('\x01');
 return;
}

/* @@ 0xFFF1D455 sub_FFF1D455 | 40B | ghidra | callers(1): sub_FFF1B612 */
bool sub_FFF1D455(void)
{
 bool bVar1;
 bVar1 = sub_FFF175AE(0x1fbc0,&DAT_0000d610,1);
 DAT_0000d611 = DAT_0000d610;
 return bVar1;
}

/* @@ 0xFFF1D47D sub_FFF1D47D | 42B | ghidra | callers(2): sub_FFF1B771, sub_FFF1CF3E */
uint sub_FFF1D47D(uint param_1)
{
 bool bVar1;
 if (DAT_0000d610 == DAT_0000d611) {
  return param_1;
 }
 DAT_0000d611 = DAT_0000d610;
 bVar1 = sub_FFF1754D(0x1fbc0,(byte *)&DAT_0000d610,1);
 return (uint)bVar1;
}

/* @@ 0xFFF1D4A7 sub_FFF1D4A7 | 22B | ghidra | callers(1): sub_FFF1B771 */
bool sub_FFF1D4A7(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1ffe0,&DAT_fff9b488,0x10);
 return bVar1;
}

/* @@ 0xFFF1D4BD sub_FFF1D4BD | 22B | ghidra | callers(4): sub_FFF0D598, sub_FFF1C721, sub_FFF1C739, sub_FFF1C74E */
bool sub_FFF1D4BD(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1fbf0,&DAT_fff9b498,0x10);
 return bVar1;
}

/* @@ 0xFFF1D4D3 sub_FFF1D4D3 | 24B | ghidra | callers(1): sub_FFF1C721 */
bool sub_FFF1D4D3(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1e390,(byte *)"IcomCloneFormat3",0x10);
 return bVar1;
}

/* @@ 0xFFF1D4EB sub_FFF1D4EB | 22B | ghidra | callers(4): sub_FFF0C3B9, sub_FFF0C94B, sub_FFF1B771, sub_FFF1C721 */
bool sub_FFF1D4EB(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1fbf0,&DAT_fff9b4a8,0x10);
 return bVar1;
}

/* @@ 0xFFF1D501 sub_FFF1D501 | 21B | ghidra | callers(1): sub_FFF1C739 | strings: PartialVFO Rst */
bool sub_FFF1D501(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1fbf0,(byte *)"PartialVFO Rst",7);
 return bVar1;
}

/* @@ 0xFFF1D516 sub_FFF1D516 | 21B | ghidra | callers(1): sub_FFF0D598 */
bool sub_FFF1D516(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1fbf0,(byte *)0xfff9b4bf,7);
 return bVar1;
}

/* @@ 0xFFF1D52B sub_FFF1D52B | 22B | ghidra | callers(2): sub_FFF0C3B9, sub_FFF0C94B */
bool sub_FFF1D52B(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0x1e390,&DAT_fff9b4a8,0x10);
 return bVar1;
}

/* @@ 0xFFF1D541 sub_FFF1D541 | 52B | ghidra | callers(2): sub_FFF1B612, sub_FFF1B771 */
uint sub_FFF1D541(void)
{
 int iVar1;
 char acStack_10 [16];
 sub_FFF175AE(0x1ffe0,acStack_10,0x10);
 iVar1 = sub_FFF7B5FB(&DAT_fff9b488,acStack_10,0x10);
 if (iVar1 < 0) {
  return 0xffffffff;
 }
 return (uint)(0 < iVar1);
}

/* @@ 0xFFF1D575 sub_FFF1D575 | 120B | ghidra | callers(2): sub_FFF1B612, sub_FFF1B771 */
undefined4 sub_FFF1D575(void)
{
 undefined4 *puVar1;
 char *pcVar2;
 undefined **ppuVar3;
 char *pcVar4;
 int iVar5;
 int iVar6;
 uint uVar7;
 undefined4 uVar8;
 undefined4 local_40;
 byte local_3c [12];
 char acStack_30 [16];
 char acStack_20 [16];
 puVar1 = &local_40;
 ppuVar3 = &PTR_aPartialvfoRst_fff9e34a;
 uVar8 = 0;
 for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar1 = *(undefined1 *)ppuVar3;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  ppuVar3 = (undefined **)((int)ppuVar3 + 1);
 }
 sub_FFF175AE(0x1fbf0,acStack_30,0x10);
 puVar1 = &local_40;
 iVar5 = 2;
 while( true ) {
  pcVar2 = acStack_20;
  pcVar4 = &DAT_fff9b498;
  for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar2 = *pcVar4;
   pcVar2 = pcVar2 + 1;
   pcVar4 = pcVar4 + 1;
  }
  pcVar2 = (char *)*puVar1;
  pcVar4 = acStack_20;
  for (uVar7 = (uint)*(byte *)(puVar1 + 1); uVar7 != 0; uVar7 = uVar7 - 1) {
   *pcVar4 = *pcVar2;
   pcVar4 = pcVar4 + 1;
   pcVar2 = pcVar2 + 1;
  }
  iVar6 = sub_FFF7B5FB(acStack_20,acStack_30,0x10);
  if (iVar6 == 0) break;
  puVar1 = puVar1 + 2;
  iVar5 = iVar5 + -1;
  if (iVar5 == 0) {
   iVar5 = sub_FFF7B5FB(&DAT_fff9b498,acStack_30,0x10);
   if (iVar5 < 0) {
    uVar8 = 0xffffffff;
   }
   else if (0 < iVar5) {
    uVar8 = 1;
   }
   return uVar8;
  }
 }
 return 0;
}

/* @@ 0xFFF1D5ED sub_FFF1D5ED | 51B | ghidra | callers(2): sub_FFF1B612, sub_FFF1B771 | strings: PartialVFO Rst */
uint sub_FFF1D5ED(void)
{
 int iVar1;
 char acStack_10 [16];
 sub_FFF175AE(0x1fbf0,acStack_10,0x10);
 iVar1 = sub_FFF7B5FB("PartialVFO Rst",acStack_10,7);
 if (iVar1 < 0) {
  return 0xffffffff;
 }
 return (uint)(0 < iVar1);
}

/* @@ 0xFFF1D620 sub_FFF1D620 | 56B | ghidra | callers(2): sub_FFF1B612, sub_FFF1B771 */
undefined4 sub_FFF1D620(void)
{
 int iVar1;
 undefined4 uVar2;
 char acStack_14 [16];
 uVar2 = 0;
 sub_FFF175AE(0x1fbf0,acStack_14,0x10);
 iVar1 = sub_FFF7B5FB("VFO Rst",acStack_14,7);
 if (iVar1 < 0) {
  uVar2 = 0xffffffff;
 }
 else if (0 < iVar1) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF1D658 sub_FFF1D658 | 112B | ghidra | callers(3): sub_FFF0D4F9, sub_FFF1B612, sub_FFF1B771 */
bool sub_FFF1D658(char param_1)
{
 bool bVar2;
 int iVar1;
 char acStack_1c [16];
 char local_c [4];
 bVar2 = sub_FFF175AE(0x1e390,acStack_1c,0x10);
 if (bVar2) {
  return true;
 }
 iVar1 = sub_FFF7B5FB("IcomCloneFormat3",acStack_1c,0x10);
 if (iVar1 == 0) {
  sub_FFF175AE(0x1c385,local_c,1);
  if (param_1 == '\0') {
   if (local_c[0] == '\x02') {
    return false;
   }
   if (local_c[0] == '\x01') {
    return false;
   }
  }
  else if (local_c[0] == '\x02') {
   return iVar1 != 0;
  }
 }
 return true;
}

/* @@ 0xFFF1D6C8 sub_FFF1D6C8 | 7B | ghidra | callers(1): sub_FFF282F3 */
undefined * sub_FFF1D6C8(void)
{
 return &DAT_fff9b490;
}

/* @@ 0xFFF1D6CF sub_FFF1D6CF | 7B | ghidra | callers(1): sub_FFF282D5 */
undefined * sub_FFF1D6CF(void)
{
 return &DAT_fff9b4a0;
}

/* @@ 0xFFF1D6D6 sub_FFF1D6D6 | 7B | ghidra | callers(2): sub_FFF0D035, sub_FFF28281 */
undefined * sub_FFF1D6D6(void)
{
 return &DAT_fff9b480;
}

/* @@ 0xFFF1D6DD sub_FFF1D6DD | 43B | ghidra | callers(32): sub_FFF07938, sub_FFF07B3A, sub_FFF07CB4, sub_FFF07E0E, sub_FFF07F4C */
undefined1 sub_FFF1D6DD(void)
{
 undefined1 uVar1;
 undefined4 *puVar2;
 if ((DAT_0000d3be & 0x80) != 0) {
  return 0;
 }
 puVar2 = &DAT_0000d3bf;
 if (DAT_0000d5ad != '\0') {
  puVar2 = &DAT_0000d3e3;
 }
 uVar1 = sub_FFF0E479(*(byte *)(puVar2 + 1) & 0xf);
 return uVar1;
}

/* @@ 0xFFF1D708 sub_FFF1D708 | 49B | ghidra | callers(2): sub_FFF1D739, sub_FFF1F1F9 */
int sub_FFF1D708(void)
{
 char cVar1;
 undefined4 *puVar2;
 if ((DAT_0000d3be & 0x80) != 0) {
  return 0;
 }
 puVar2 = &DAT_0000d3bf;
 if (DAT_0000d5ad != '\0') {
  puVar2 = &DAT_0000d3e3;
 }
 cVar1 = sub_FFF0E487(*(byte *)(puVar2 + 1) & 0xf,(*(byte *)((int)puVar2 + 5) & 0x80) != 0);
 return (int)cVar1;
}

/* @@ 0xFFF1D739 sub_FFF1D739 | 236B | ghidra | callers(3): sub_FFF1DA7C, sub_FFF20CDB, sub_FFF266AD */
char sub_FFF1D739(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 char cVar4;
 if (DAT_0000d5b7 == '\x01') {
  cVar4 = '7';
  if (DAT_00002c10 == '\0') {
   if (DAT_00002c1e == '\x01') {
    cVar4 = '8';
   }
   else if (DAT_00002c1e == '\x02') {
    cVar4 = '9';
   }
   else if (DAT_00002c1e == '\x03') {
    cVar4 = ':';
   }
  }
  else {
   cVar4 = ';';
  }
 }
 else {
  uVar1 = (uint)DAT_0000c0d9;
  cVar4 = '\0';
  if (uVar1 < 0x25) {
   cVar4 = *(char *)((int)&PTR_DAT_fff9b520 + uVar1);
   if ((uVar1 == 1) || (uVar1 == 2)) {
    iVar3 = sub_FFF1D708();
    cVar4 = cVar4 + *(char *)((int)&PTR_DAT_fff9b5e5 + iVar3);
   }
   else {
    if (uVar1 == 9) {
     if ((DAT_0000d408 & 0x80) != 0) {
      return cVar4;
     }
     if ((DAT_0000d408 & 0x40) == 0) {
      return cVar4;
     }
     cVar4 = cVar4 + '\x01';
     if ((DAT_0000c101 & 0x80) == 0) {
      return cVar4;
     }
     if (((DAT_0000c101 & 0x7f) >> 3 & 3) != 0) {
      return cVar4;
     }
    }
    else if (uVar1 == 0xb) {
     if ((DAT_0000c101 & 4) != 0) {
      return cVar4 + '\x02';
     }
     if (DAT_0000d60f != '\x02') {
      return cVar4;
     }
    }
    else {
     if (uVar1 == 0x12) {
      bVar2 = DAT_0000c0fe & 0x80;
     }
     else {
      if (uVar1 != 0x14) {
       return cVar4;
      }
      bVar2 = DAT_0000c10f & 0x40;
     }
     if (bVar2 == 0) {
      return cVar4;
     }
    }
    cVar4 = cVar4 + '\x01';
   }
  }
 }
 return cVar4;
}

/* @@ 0xFFF1D825 sub_FFF1D825 | 79B | ghidra | callers(1): sub_FFF1E125 */
undefined4 sub_FFF1D825(short param_1)
{
 undefined4 uVar1;
 short *psVar2;
 short sVar3;
 code *pcVar4;
 psVar2 = &DAT_fff7f208;
 sVar3 = 0x118;
 do {
  if (param_1 == *psVar2) break;
  sVar3 = sVar3 + -1;
  psVar2 = psVar2 + 4;
 } while (sVar3 != 0);
 pcVar4 = sub_FFF1ED0B;
 if (sVar3 != 0) {
  pcVar4 = *(code **)(psVar2 + 2);
 }
 uVar1 = (*pcVar4)();
 return uVar1;
}

/* @@ 0xFFF1D84D sub_FFF1D84D | 39B | ghidra | callers(0):  */
void sub_FFF1D84D(short *param_1)
{
 short sVar1;
 if (DAT_00003418 != 0) {
  for (; sVar1 = *param_1, sVar1 != -1; param_1 = param_1 + 2) {
   if ((sVar1 == -2) || (sVar1 == DAT_00003418)) {
    DAT_00003418 = param_1[1];
    return;
   }
  }
 }
 return;
}

/* @@ 0xFFF1D874 sub_FFF1D874 | 13B | ghidra | callers(4): sub_FFF1D881, sub_FFF1D8CA, sub_FFF1DE4F, sub_FFF1E125 */
void sub_FFF1D874(void)
{
 _DAT_0000ab0b = 0;
 DAT_0000ab0d = 0;
 return;
}

/* @@ 0xFFF1D881 sub_FFF1D881 | 12B | ghidra | callers(11): sub_FFF1EBB1, sub_FFF1EC80, sub_FFF1F93E, sub_FFF1F9CC, sub_FFF1FA91 */
void sub_FFF1D881(void)
{
 sub_FFF1D874();
 DAT_0000aafc = DAT_0000aafc | 4;
 return;
}

/* @@ 0xFFF1D88D sub_FFF1D88D | 39B | ghidra | callers(3): sub_FFF1D8CA, sub_FFF1DA7C, sub_FFF2501F */
char sub_FFF1D88D(byte param_1)
{
 char cVar1;
 byte bVar2;
 byte *pbVar3;
 if (param_1 == 0xff) {
  cVar1 = -1;
 }
 else {
  bVar2 = 0;
  pbVar3 = &DAT_fff9b54b;
  do {
   if (param_1 < *pbVar3) break;
   bVar2 = bVar2 + 1;
   pbVar3 = pbVar3 + 1;
  } while (bVar2 < 6);
  cVar1 = bVar2 - 1;
 }
 return cVar1;
}

/* @@ 0xFFF1D8B4 sub_FFF1D8B4 | 7B | ghidra | callers(1): sub_FFF2501F */
undefined1 * sub_FFF1D8B4(void)
{
 return &DAT_0000ab0b;
}

/* @@ 0xFFF1D8BB sub_FFF1D8BB | 15B | ghidra | callers(4): sub_FFF39EE5, sub_FFF3AADC, sub_FFF422A2, sub_FFF422C0 */
bool sub_FFF1D8BB(void)
{
 return DAT_0000ab08 == '0';
}

/* @@ 0xFFF1D8CA sub_FFF1D8CA | 434B | ghidra | callers(1): sub_FFF1DECF */
bool sub_FFF1D8CA(void)
{
 byte bVar1;
 byte bVar2;
 char *pcVar3;
 char cVar4;
 undefined1 *puVar5;
 int iVar6;
 int iVar7;
 char local_1c [4];
 byte local_18;
 bool local_14;
 undefined1 local_10;
 pcVar3 = local_1c;
 puVar5 = &DAT_0000b5bc;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar3 = *puVar5;
  pcVar3 = pcVar3 + 1;
  puVar5 = puVar5 + 1;
 }
 if (local_1c[1] == 0) {
  iVar6 = 0;
  goto LAB_fff1d9ff;
 }
 if ((DAT_0000aafc & 4) == 0) {
  local_18 = sub_FFF1D88D(local_1c[1]);
  if ((local_18 == 0xff) ||
   ((((local_18 == 1 && (DAT_0000b1fa != '\x01')) && (DAT_0000b1fa != '\x02')) ||
    (**(char **)(&DAT_fff7fac8 + (uint)local_18 * 4) != local_1c[0])))) goto LAB_fff1d9f7;
  cVar4 = sub_FFF10EC0();
  local_14 = cVar4 != '\0';
  if (cVar4 != '\0') {
   if (local_18 == 3) goto LAB_fff1d969;
   goto LAB_fff1d9f7;
  }
  if ((DAT_0000b43a != '\0') && (local_18 != 2)) goto LAB_fff1d9f7;
LAB_fff1d969:
  iVar6 = sub_FFF7B5FB(&DAT_0000b1e4,local_1c,3);
  if (iVar6 == 0) {
   iVar7 = 0;
   local_10 = 0;
   if ((DAT_0000aafc & 0x10) != 0) {
    iVar7 = 1;
    local_10 = 1;
    if ((((DAT_0000c0d9 == 0x26) && ((&DAT_fff81d38)[(uint)DAT_0000341e * 0x20] == '\x03')) ||
      ((DAT_0000c0d9 == 0x38 && (DAT_0000af88 == '\x01')))) ||
     ((DAT_0000c0d9 == 0x3c && (DAT_0000af88 == '\x01')))) {
     iVar7 = 2;
     local_10 = 2;
    }
   }
   iVar6 = 4;
   if ((byte)(&DAT_fff9b551)[iVar7] <= DAT_0000da22) {
    iVar6 = 3;
    DAT_0000aafc = DAT_0000aafc & 0xef;
    DAT_0000da22 = 0;
   }
  }
  else {
   iVar6 = 2;
   if ((DAT_0000aafc & 8) != 0) goto LAB_fff1d9f7;
  }
 }
 else {
LAB_fff1d9f7:
  iVar6 = 1;
 }
LAB_fff1d9ff:
 pcVar3 = local_1c;
 puVar5 = &DAT_0000b1e4;
 for (iVar7 = 3; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar5 = *pcVar3;
  puVar5 = puVar5 + 1;
  pcVar3 = pcVar3 + 1;
 }
 if (iVar6 == 1) {
  bVar1 = DAT_0000aafc | 0xc;
  DAT_0000ab08 = 0;
  bVar2 = DAT_0000aafc & 0x80;
  DAT_0000aafc = bVar1;
  if (bVar2 != 0) goto LAB_fff1da72;
 }
 else {
  if (iVar6 == 2) {
   DAT_0000ab08 = 0x30;
   DAT_0000ab07 = 0xff;
   DAT_0000aafc = DAT_0000aafc & 0xfb | 8;
   goto LAB_fff1da72;
  }
  if (iVar6 == 3) {
   DAT_0000ab08 = 0x31;
   DAT_0000aafc = DAT_0000aafc & 0xfb | 8;
   goto LAB_fff1da72;
  }
  if (iVar6 == 4) {
   DAT_0000ab08 = 0;
   DAT_0000aafc = DAT_0000aafc & 0xfb | 8;
   goto LAB_fff1da72;
  }
  DAT_0000aafc = DAT_0000aafc & 0xf3;
 }
 DAT_0000ab08 = 0;
 sub_FFF1D874();
LAB_fff1da72:
 return (DAT_0000aafc & 8) != 0;
}

/* @@ 0xFFF1DA7C sub_FFF1DA7C | 523B | ghidra | callers(1): sub_FFF1E125 */
short sub_FFF1DA7C(char param_1)
{
 uint uVar1;
 char cVar3;
 int iVar2;
 bool bVar4;
 int iVar5;
 byte bVar6;
 uint uVar7;
 int iVar8;
 uint uVar9;
 byte bVar10;
 short sVar11;
 bool bVar12;
 bVar12 = false;
 cVar3 = sub_FFF1D88D(DAT_0000b1e5);
 iVar2 = (int)cVar3;
 sVar11 = 0;
 uVar9 = 0;
 if (iVar2 != 0) {
  uVar9 = (byte)(&DAT_fff9b544)[iVar2] + 1;
 }
 uVar1 = (uint)DAT_0000b1e4;
 uVar7 = uVar1 + uVar9;
 if ((uVar9 <= uVar7) && (uVar7 <= (byte)(&DAT_fff9b545)[iVar2])) {
  if (uVar7 == 0) {
   iVar8 = 0;
  }
  else {
   iVar8 = *(ushort *)(&DAT_fff8c948 + uVar7 * 2) + 1;
  }
  iVar5 = ((uint)DAT_0000b1e5 - (uint)(byte)(&DAT_fff9b54b)[iVar2]) + iVar8;
  if (((iVar8 <= iVar5) && (iVar5 <= (int)(uint)*(ushort *)(&DAT_fff8c94a + uVar7 * 2))) &&
   ((param_1 == '0' || ((param_1 == '1' && ((&DAT_fff8c290)[iVar5 * 4] != '\0')))))) {
   if (param_1 == '1') {
    DAT_0000aafc = DAT_0000aafc | 0x40;
   }
   bVar12 = (&DAT_fff8c290)[iVar5 * 4] != '\0';
   sVar11 = *(short *)(&DAT_fff8c28e + iVar5 * 4);
  }
 }
 if ((sVar11 == 0x101) || (sVar11 == 0x10f)) {
  DAT_0000aafb = DAT_0000b1e6;
 }
 else if (sVar11 == 0x50) {
  DAT_0000aafb = DAT_0000b1e5 - (&DAT_fff9b54b)[iVar2];
  cVar3 = sub_FFF1D739();
  iVar2 = cVar3 * 0x14 + (uint)DAT_0000aafb * 4;
  bVar12 = false;
  if (((DAT_0000aafc & 0x40) == 0) || ((&DAT_fff8afec)[iVar2] != '\0')) {
   sVar11 = *(short *)(&DAT_fff8afea + iVar2);
   if ((&DAT_fff8afec)[iVar2] != '\0') {
    bVar12 = true;
   }
  }
  else {
   sVar11 = 0;
  }
  cVar3 = sub_FFF11D35();
  if (((cVar3 != '\0') && (sVar11 != 0)) && (bVar4 = sub_FFF2103B(), !bVar4)) {
   sub_FFF11A3B();
  }
 }
 else if (((sVar11 == 0xc0) || (sVar11 == 0xc1)) || (sVar11 == 0xc2)) {
  bVar6 = DAT_0000b1e5 - (&DAT_fff9b54b)[iVar2];
  if ((uVar1 == 0xb) || (uVar1 == 0x11)) {
   uVar9 = 2;
  }
  else if (uVar1 == 0xc) {
   uVar9 = 3;
  }
  else {
   uVar9 = 1;
  }
  bVar10 = bVar6;
  if (uVar9 != 0) {
   bVar10 = (byte)(bVar6 / uVar9);
  }
  DAT_0000aafb = bVar6 - bVar10 * (char)uVar9;
 }
 else if ((((((sVar11 == 0x100) || (sVar11 == 0x108)) || (sVar11 == 0x10c)) ||
      ((sVar11 == 0x10e || (sVar11 == 0x4d)))) ||
     ((sVar11 == 0x4f || ((sVar11 == 0xf0 || (sVar11 == 0x51)))))) ||
     ((sVar11 == 0xb8 || (((sVar11 == 0xbf || (sVar11 == 0xc6)) || (sVar11 == 0x11b)))))) {
  DAT_0000aafb = DAT_0000b1e5 - (&DAT_fff9b54b)[iVar2];
 }
 else if (sVar11 == 0xba) {
  DAT_0000aafb = (DAT_0000b1e5 - (&DAT_fff9b54b)[iVar2]) - 8;
 }
 if (bVar12) {
  if ((DAT_0000aafc & 0x40) == 0) {
   DAT_0000aafc = DAT_0000aafc & 0xef;
  }
  else {
   DAT_0000aafc = DAT_0000aafc | 0x10;
  }
  DAT_0000da22 = 0;
 }
 return sVar11;
}

/* @@ 0xFFF1DC87 sub_FFF1DC87 | 19B | ghidra | callers(1): sub_FFF1DE4F */
void sub_FFF1DC87(void)
{
 DAT_0000ab03 = 0;
 DAT_0000ab04 = 0;
 return;
}

/* @@ 0xFFF1DC9A sub_FFF1DC9A | 186B | ghidra | callers(1): sub_FFF1DECF */
void sub_FFF1DC9A(void)
{
 ushort uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 if (9 < (byte)DAT_0000da1e) {
  DAT_0000da1e._1_1_ = 0;
  uVar1 = DAT_00088064;
  uVar2 = 0;
  uVar3 = (int)(uint)uVar1 >> 2;
  if (uVar3 < 0xe6) {
   if (uVar3 < 0xca) {
    if (uVar3 < 0xaf) {
     if (uVar3 < 0x90) {
      if (uVar3 < 0x67) {
       if (uVar3 < 0x27) {
        uVar2 = 6;
        uVar4 = 0x1e;
       }
       else {
        uVar2 = 5;
        uVar4 = 0x4d;
       }
      }
      else {
       uVar2 = 4;
       uVar4 = 0x80;
      }
     }
     else {
      uVar2 = 3;
      uVar4 = 0xa7;
     }
    }
    else {
     uVar2 = 2;
     uVar4 = 0xc3;
    }
   }
   else {
    uVar2 = 1;
    uVar4 = 0xdc;
   }
   if (uVar4 < uVar3) {
    uVar2 = 0xff;
   }
  }
  uVar4 = (uint)DAT_0000ab03;
  DAT_0000ab03 = (byte)uVar2;
  if ((uVar2 == uVar4) && (uVar2 != 0xff)) {
   DAT_0000ab04 = DAT_0000ab04 & 3 | (&DAT_fff7fae5)[uVar2];
  }
  if (0x4d < uVar3) {
   DAT_0000ab04 = DAT_0000ab04 & 0x3f;
  }
  if (uVar3 < 0x4f) {
   DAT_0000ab04 = DAT_0000ab04 & 0xc3;
  }
 }
 return;
}

/* @@ 0xFFF1DD54 sub_FFF1DD54 | 33B | ghidra | callers(1): sub_FFF1DE4F */
void sub_FFF1DD54(void)
{
 DAT_0000aafe = DAT_0000aafd;
 DAT_0000ab00 = DAT_0000aaff;
 return;
}

/* @@ 0xFFF1DD75 sub_FFF1DD75 | 142B | ghidra | callers(1): sub_FFF1DECF */
undefined4 sub_FFF1DD75(void)
{
 int iVar1;
 byte bVar3;
 undefined4 uVar2;
 undefined4 uVar4;
 char cVar5;
 uVar4 = 0;
 if (DAT_0000aafd != DAT_0000aafe) {
  cVar5 = DAT_0000aafd - DAT_0000aafe;
  DAT_0000aafe = DAT_0000aafd;
  if (DAT_0000d5b7 != '\x01') {
   if (cVar5 < '\0') {
    DAT_0000aafe = DAT_0000aafd;
    return 0x15;
   }
   DAT_0000aafe = DAT_0000aafd;
   return 0x14;
  }
  if ((DAT_00002c10 != '\0') &&
   ((iVar1 = sub_FFF0346F(), iVar1 != 0 || (iVar1 = sub_FFF0345A(), iVar1 == 0)))) {
   if (cVar5 < '\0') {
    uVar2 = sub_FFF03664();
    bVar3 = (byte)uVar2;
   }
   else {
    uVar2 = sub_FFF03660();
    bVar3 = (byte)uVar2;
   }
   sub_FFF05BD0(bVar3);
  }
 }
 cVar5 = DAT_0000ab00;
 if (DAT_0000aaff != DAT_0000ab00) {
  DAT_0000ab00 = DAT_0000aaff;
  uVar4 = 0x17;
  if (-1 < (char)(DAT_0000aaff - cVar5)) {
   uVar4 = 0x16;
  }
 }
 return uVar4;
}

/* @@ 0xFFF1DE03 sub_FFF1DE03 | 76B | ghidra | callers(2): sub_FFF1DE4F, sub_FFF1DECF */
void sub_FFF1DE03(void)
{
 bool bVar1;
 bVar1 = (DAT_0000d961 & 1) != 0;
 if (((DAT_0000d5ac & 0x80) != 0) != bVar1) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  if (bVar1) {
   DAT_0000d5ac = DAT_0000d5ac | 0x80;
  }
  else {
   DAT_0000d5ac = DAT_0000d5ac & 0x7f;
  }
 }
 if (((DAT_0000d5ac & 0x20) != 0) != ((DAT_0000b5b9 & 1) != 0)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  if ((DAT_0000b5b9 & 1) == 0) {
   DAT_0000d5ac = DAT_0000d5ac & 0xdf;
  }
  else {
   DAT_0000d5ac = DAT_0000d5ac | 0x20;
  }
 }
 return;
}

/* @@ 0xFFF1DE4F sub_FFF1DE4F | 128B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF1DE4F(void)
{
 undefined1 *puVar1;
 undefined **ppuVar2;
 undefined1 *puVar3;
 int iVar4;
 sub_FFF1DC87();
 sub_FFF1DD54();
 DAT_0000ab06 = 0;
 puVar1 = &DAT_0000b1de;
 ppuVar2 = &PTR_boot_intvec_241_fff9b554;
 for (iVar4 = 5; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)ppuVar2;
  puVar1 = puVar1 + 1;
  ppuVar2 = (undefined **)((int)ppuVar2 + 1);
 }
 DAT_0000ab05 = 0;
 _DAT_0000ab11 = 0xffffffff;
 DAT_0000aafc = DAT_0000aafc & 0x41;
 DAT_0000ab0a = 0xff;
 puVar3 = &DAT_0000b5bc;
 puVar1 = &DAT_0000b1e4;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF1D874();
 puVar3 = &DAT_0000ab0b;
 puVar1 = &DAT_0000ab0e;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 DAT_0000d5ac = DAT_0000d5ac & 0x5f;
 sub_FFF1DE03();
 return;
}

/* @@ 0xFFF1DECF sub_FFF1DECF | 140B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
undefined1 * sub_FFF1DECF(void)
{
 bool bVar3;
 int iVar1;
 bool bVar4;
 char cVar5;
 undefined1 *puVar2;
 undefined1 *puVar6;
 bVar3 = sub_FFF1D8CA();
 sub_FFF1DC9A();
 iVar1 = sub_FFF1DD75();
 bVar4 = sub_FFF05D26();
 if ((bVar4) || ((DAT_0000aafc & 0x80) != 0)) goto LAB_fff1df24;
 cVar5 = DAT_0000ab08;
 if (bVar3) {
joined_r0xfff1df04:
  if (cVar5 == '\0') goto LAB_fff1df24;
 }
 else if (iVar1 == 0) {
  cVar5 = sub_FFF1DFA9();
  if (cVar5 == '\0') {
   cVar5 = sub_FFF1E050();
   goto joined_r0xfff1df04;
  }
 }
 else {
  DAT_0000ab08 = (char)iVar1;
 }
 sub_FFF1E125();
 sub_FFF05D70();
LAB_fff1df24:
 sub_FFF1EBB1();
 sub_FFF1DE03();
 iVar1 = sub_FFF7B5FB(&DAT_0000ab0b,&DAT_0000ab0e,3);
 if (iVar1 == 0) {
  puVar2 = (undefined1 *)0x0;
 }
 else {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  puVar6 = &DAT_0000ab0b;
  puVar2 = &DAT_0000ab0e;
  for (iVar1 = 3; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = *puVar6;
   puVar2 = puVar2 + 1;
   puVar6 = puVar6 + 1;
  }
 }
 return puVar2;
}

/* @@ 0xFFF1DF5B sub_FFF1DF5B | 39B | ghidra | callers(1): sub_FFF1DFA9 */
undefined1 * sub_FFF1DF5B(uint param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 uVar1 = param_1 & 0xff;
 if (uVar1 < 5) {
  puVar2 = &DAT_0000b5b6 + uVar1;
 }
 else {
  puVar2 = &DAT_0000ab04;
  if (5 < uVar1) {
   puVar2 = &DAT_0000aa39 + uVar1;
  }
 }
 return puVar2;
}

/* @@ 0xFFF1DF82 sub_FFF1DF82 | 39B | ghidra | callers(1): sub_FFF1DFA9 */
undefined1 * sub_FFF1DF82(uint param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 uVar1 = param_1 & 0xff;
 if (uVar1 < 5) {
  puVar2 = &DAT_0000b1de + uVar1;
 }
 else {
  puVar2 = &DAT_0000ab05;
  if (5 < uVar1) {
   puVar2 = &DAT_0000ab0b + uVar1;
  }
 }
 return puVar2;
}

/* @@ 0xFFF1DFA9 sub_FFF1DFA9 | 167B | ghidra | callers(1): sub_FFF1DECF */
char sub_FFF1DFA9(void)
{
 byte bVar1;
 byte *pbVar2;
 undefined1 *puVar3;
 uint uVar4;
 char cVar5;
 uint uVar6;
 uVar6 = (uint)DAT_0000ab06;
 DAT_0000ab06 = (byte)(uVar6 + 1);
 if (9 < (uVar6 + 1 & 0xff)) {
  DAT_0000ab06 = 0;
 }
 pbVar2 = sub_FFF1DF5B(uVar6);
 uVar4 = (uint)*pbVar2;
 pbVar2 = sub_FFF1DF82(uVar6);
 cVar5 = '\0';
 bVar1 = *pbVar2;
 if ((DAT_0000c403 != '\0') && ((uVar6 == 4 || (uVar6 == 5)))) {
  uVar4 = uVar4 & 0x3f;
 }
 if (uVar4 != bVar1) {
  puVar3 = sub_FFF1DF82(uVar6);
  *puVar3 = (char)uVar4;
  uVar4 = (uVar4 ^ (byte)"PartialVFO Rst"[uVar6 + 0xe]) & (bVar1 ^ uVar4);
  if (uVar4 != 0) {
   uVar6 = uVar6 << 3;
   for (; (uVar4 & 1) == 0; uVar4 = uVar4 >> 1) {
    uVar6 = uVar6 + 1;
   }
   cVar5 = (&DAT_fff9b4d0)[uVar6 & 0xff];
   if ((((DAT_0000c0cf & 4) == 0) || ((uVar6 & 0xff) < 0x30)) || (cVar5 == '\x1a')) {
    if (cVar5 == '\0') {
     return '\0';
    }
   }
   else {
    cVar5 = '\x1d';
   }
   DAT_0000ab07 = (undefined1)uVar6;
   DAT_0000ab08 = cVar5;
  }
 }
 return cVar5;
}

/* @@ 0xFFF1E050 sub_FFF1E050 | 213B | ghidra | callers(1): sub_FFF1DECF */
undefined1 sub_FFF1E050(void)
{
 bool bVar1;
 bool bVar2;
 byte bVar3;
 bool bVar4;
 byte local_4;
 bVar1 = (DAT_0000b1e2 & 0x80) != 0 || (DAT_0000ab05 & 0x80) != 0;
 if (bVar1) {
  local_4 = DAT_0000b1e2;
 }
 else {
  local_4 = DAT_0000b1e2 & 0x7f;
 }
 bVar2 = (local_4 & 0x40) != 0 || (DAT_0000ab05 & 0x40) != 0;
 if ((DAT_0000c0cf & 4) == 0) {
  bVar1 = bVar1 || (DAT_0000ab11 & 4) != 0;
  if (bVar2 || (DAT_0000ab12 & 0x20) != 0) {
   bVar2 = true;
  }
  else {
   bVar2 = false;
  }
 }
 bVar4 = (DAT_0000aafc & 2) == 0;
 if ((bVar4) || ((char)(bVar1 + bVar2) != '\0')) {
  if (((char)(bVar1 + bVar2) == '\x01') && (bVar4)) {
   bVar3 = 0x7d;
   if ((DAT_0000aafc & 0x20) != 0) {
    bVar3 = DAT_0000ab09;
   }
   if ((byte)DAT_0000da2d < bVar3) {
    return 0;
   }
   DAT_0000aafc = DAT_0000aafc & 0xdf;
   DAT_0000da2d._1_1_ = 0;
   DAT_0000ab08 = 0x3d;
   if (bVar2 == false) {
    DAT_0000ab08 = 0x3c;
   }
   return DAT_0000ab08;
  }
 }
 else {
  DAT_0000aafc = DAT_0000aafc & 0xfd;
 }
 DAT_0000da2d._1_1_ = 0;
 DAT_0000aafc = DAT_0000aafc & 0xdf;
 return 0;
}

/* @@ 0xFFF1E125 sub_FFF1E125 | 2700B | ghidra | callers(1): sub_FFF1DECF */
void sub_FFF1E125(void)
{
 bool bVar6;
 bool bVar7;
 char cVar8;
 int iVar1;
 byte bVar9;
 undefined **ppuVar2;
 short *psVar3;
 undefined1 *puVar4;
 undefined4 uVar5;
 undefined1 *puVar10;
 ushort uVar11;
 uint uVar12;
 uVar12 = (uint)DAT_0000ab08;
 if (((uVar12 != 0) && ((uVar12 < 0x32 || (0x35 < uVar12)))) &&
  ((uVar12 < 0x38 || (0x3b < uVar12)))) {
  sub_FFF24386();
 }
 bVar7 = false;
 if (((uVar12 != 0) && ((uVar12 < 0x32 || (0x35 < uVar12)))) &&
  ((uVar12 < 0x38 || (0x3b < uVar12)))) {
  if ((((uVar12 == 1) || (uVar12 == 2)) || (uVar12 == 0x3c)) || (uVar12 == 0x3d)) {
   if (DAT_0000c403 == '\0') {
LAB_fff1e197:
    bVar6 = sub_FFF0A067();
    if (bVar6) {
     bVar7 = true;
    }
   }
  }
  else {
   if ((uVar12 != 4) || (bVar6 = sub_FFF2103B(), bVar6)) goto LAB_fff1e197;
   sub_FFF0A053();
  }
 }
 if ((((uVar12 == 0) || ((0x31 < uVar12 && (uVar12 < 0x36)))) ||
   ((0x37 < uVar12 && (uVar12 < 0x3c)))) ||
  ((((uVar12 == 0x14 || (uVar12 == 0x15)) || (uVar12 == 0x16)) || (uVar12 == 0x17)))) {
LAB_fff1e1df:
  if (bVar7) goto LAB_fff1e1e2;
  bVar7 = sub_FFF2103B();
  if ((bVar7) && (uVar12 == 4)) {
   uVar11 = 0x10;
  }
  else if (uVar12 < 0x3c) {
   DAT_0000aafc = DAT_0000aafc & 0xbf;
   if (uVar12 < 0x38) {
    if (0x35 < uVar12) {
     uVar12 = uVar12 - 0x35;
     goto LAB_fff1e221;
    }
   }
   else {
    uVar12 = uVar12 - 6;
LAB_fff1e221:
    uVar12 = uVar12 & 0xff;
   }
   cVar8 = (char)uVar12;
   if (uVar12 < 0x32) {
    if (uVar12 < 0x30) {
     if (uVar12 < 0x25) {
      uVar11 = *(ushort *)(&DAT_fff8af8a + uVar12 * 2);
     }
     else {
      DAT_0000aafb = cVar8 + -0x25;
      uVar11 = 0x3f;
     }
    }
    else {
     uVar11 = sub_FFF1DA7C(cVar8);
    }
   }
   else {
    DAT_0000aafb = cVar8 + -0x32;
    uVar11 = 0;
    if (((DAT_0000c310 != '\0') || (DAT_0000c311 != '\0')) || (DAT_0000c312 != '\0')) {
     sub_FFF24386();
     sub_FFF3D9DE();
     bVar7 = sub_FFF0A067();
     if ((!bVar7) && (uVar11 = 2, (DAT_0000d5f8 & 0x80) == 0)) {
      cVar8 = sub_FFF0E479(DAT_0000d5f9 & 0xf);
      if ((cVar8 == '\x01') && (DAT_0000c311 != '\0')) {
       uVar11 = 0x73;
      }
      else if ((((cVar8 == '\0') || (cVar8 == '\x03')) ||
          ((cVar8 == '\x04' || (cVar8 == '\x05')))) && (DAT_0000c310 != '\0')) {
       uVar11 = 0x92;
      }
      else if ((((DAT_0000c0d9 == 0x12) || (DAT_0000c0d9 == 0x13)) || (DAT_0000c0d9 == 0x14))
          && ((cVar8 == '\x02' && (DAT_0000c312 != '\0')))) {
       uVar11 = 0x83;
      }
     }
    }
   }
  }
  else {
   DAT_0000aafc = DAT_0000aafc | 0x40;
   uVar11 = *(ushort *)(&DAT_fff8af10 + uVar12 * 2);
  }
 }
 else {
  if ((uVar12 != 5) && (uVar12 != 0x1a)) {
   sub_FFF3D9DE();
   goto LAB_fff1e1df;
  }
  bVar6 = sub_FFF3D9DE();
  if (!bVar6) goto LAB_fff1e1df;
LAB_fff1e1e2:
  uVar11 = 0;
 }
 DAT_00003418 = uVar11;
 bVar7 = sub_FFF2103B();
 if (bVar7) {
  sub_FFF1D84D((short *)&PTR_DAT_fff8bfda);
 }
 sub_FFF1D84D((short *)&LAB_fff8c04a);
 if (DAT_00003418 == 0x12) {
  bVar9 = DAT_0000c2d8;
LAB_fff1e342:
  DAT_00003418 = (ushort)(byte)(&DAT_fff9b5ed)[bVar9];
 }
 else if (DAT_00003418 == 0x13) {
  bVar9 = DAT_0000c2d9;
  goto LAB_fff1e342;
 }
 if ((DAT_00008d58 & 0x40) != 0) {
  sub_FFF1D84D((short *)&PTR_DAT_fff8bf82);
 }
 if (DAT_0000d5b7 == '\x01') {
  ppuVar2 = (undefined **)&DAT_fff8b49a;
  if (DAT_00002c10 == '\0') {
   if (DAT_00002c1e == '\0') {
    if (DAT_00003418 == 0x44) {
LAB_fff1e3e7:
     DAT_0000aafb = '\0';
     DAT_00003418 = 0x125;
    }
    else if (DAT_00003418 == 10) {
     DAT_00003418 = 0x126;
    }
    else if (DAT_00003418 == 7) {
     DAT_00003418 = 0x127;
    }
    else if (DAT_00003418 == 8) {
     DAT_00003418 = 0x128;
    }
   }
   else if ((DAT_00002c1e == '\x01') || (DAT_00002c1e == '\x02')) {
    if (DAT_00003418 == 0x44) goto LAB_fff1e3e7;
    if (DAT_00003418 == 10) {
LAB_fff1e3f6:
     DAT_0000aafb = '\x01';
     DAT_00003418 = 0x125;
    }
    else if (DAT_00003418 == 7) {
LAB_fff1e405:
     DAT_0000aafb = '\x02';
     DAT_00003418 = 0x125;
    }
   }
   else if (DAT_00002c1e == '\x03') {
    if (DAT_00003418 == 0x44) goto LAB_fff1e3e7;
    if (DAT_00003418 == 10) goto LAB_fff1e3f6;
    if (DAT_00003418 == 7) goto LAB_fff1e405;
    if (DAT_00003418 == 8) {
     DAT_0000aafb = '\x03';
     DAT_00003418 = 0x125;
    }
   }
   ppuVar2 = (undefined **)&UNK_fff8b4ae;
  }
  iVar1 = sub_FFF0346F();
  if (iVar1 == 0) {
   iVar1 = sub_FFF0345A();
   if (iVar1 != 0) {
    ppuVar2 = &PTR_DAT_fff8b4c6;
   }
  }
  else {
   ppuVar2 = (undefined **)&DAT_fff8b4ca;
  }
  sub_FFF1D84D((short *)ppuVar2);
  goto LAB_fff1eb6f;
 }
 cVar8 = sub_FFF0C17D();
 if (cVar8 != '\0') {
  sub_FFF1D84D((short *)&DAT_fff8b4da);
  goto LAB_fff1eb6f;
 }
 cVar8 = sub_FFF36ECD();
 if (cVar8 != '\0') {
  cVar8 = sub_FFF36ECD();
  if ((cVar8 == '\x0f') || (cVar8 = sub_FFF36ECD(), cVar8 == '\x10')) {
   sub_FFF1D84D((short *)&DAT_fff8c07a);
  }
  sub_FFF1D84D((short *)&DAT_fff8c082);
 }
 cVar8 = sub_FFF10EC0();
 if (cVar8 != '\0') {
  bVar7 = sub_FFF10F04();
  if (bVar7) {
   psVar3 = (short *)&DAT_fff8c22a;
  }
  else {
   psVar3 = (short *)&DAT_fff8c156;
  }
  sub_FFF1D84D(psVar3);
  iVar1 = sub_FFF10F2B();
  if (iVar1 != 0) {
   sub_FFF1D84D((short *)&DAT_fff8c242);
  }
 }
 if ((((DAT_0000c0d9 != 0) && (DAT_0000c0d9 != 1)) && (DAT_0000c0d9 != 2)) &&
  ((DAT_0000c0d9 != 0x22 && (DAT_0000c0d9 != 0x23)))) {
  sub_FFF1D84D((short *)&DAT_fff8b4ea);
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  bVar7 = false;
 }
 else {
  sub_FFF1D84D((short *)&DAT_fff8b4f2);
  bVar7 = (DAT_0000d3be & 0x80) != 0;
 }
 if ((!bVar7) && ((0x16 < DAT_0000d5e5 || ((DAT_0000d408 & 0x80) != 0)))) {
  sub_FFF1D84D((short *)&DAT_fff8b4e2);
 }
 if ((DAT_0000d5eb & 0xf) == 8) {
  sub_FFF1D84D((short *)&DAT_fff8b4fe);
 }
 if (DAT_0000c0d9 == 0x8d) {
  sub_FFF1D84D((short *)&DAT_fff8b50a);
 }
 bVar7 = sub_FFF3BE02((uint)DAT_0000c0d9);
 if (bVar7) {
  sub_FFF1D84D((short *)&DAT_fff8b512);
 }
 if (DAT_000036ac != -1) {
  if (DAT_000036ac == '\0') {
   ppuVar2 = (undefined **)&DAT_fff8b526;
  }
  else if (DAT_000036ac == '\x01') {
   ppuVar2 = &PTR_DAT_fff8b52e;
  }
  else {
   if ((DAT_000036ac != '\x02') && (DAT_000036ac != '\x03')) goto LAB_fff1e572;
   ppuVar2 = (undefined **)&DAT_fff8b536;
  }
  sub_FFF1D84D((short *)ppuVar2);
 }
LAB_fff1e572:
 if (DAT_0000c0d9 == 0x1f) {
  sub_FFF1D84D((short *)&PTR_DAT_fff8b53e);
 }
 if (DAT_0000c0d9 == 0x20) {
  sub_FFF1D84D((short *)&DAT_fff8b546);
 }
 if (DAT_0000c0d9 == 0x21) {
  sub_FFF1D84D((short *)&DAT_fff8b54e);
 }
 if ((DAT_0000c0d9 == 0xc) && ((DAT_0000d5a8 & 0x80) != 0)) {
  sub_FFF1D84D((short *)&DAT_fff8b556);
 }
 if ((DAT_0000c0d9 == 0xa9) && (bVar7 = sub_FFF51322(), bVar7)) {
  sub_FFF1D84D((short *)&DAT_fff8b55e);
 }
 if (((DAT_0000c0d9 == 0x26) && ((&DAT_fff81d21)[(uint)DAT_0000341e * 0x20] == '\x01')) &&
  (bVar7 = sub_FFF51322(), bVar7)) {
  sub_FFF1D84D((short *)&DAT_fff8b56e);
 }
 if ((DAT_0000c0d9 == 0xa8) && (iVar1 = sub_FFF53CF9(), iVar1 != 0)) {
  sub_FFF1D84D((short *)&DAT_fff8b576);
 }
 if ((DAT_0000c0d9 == 0x8b) && (iVar1 = sub_FFF4B324(), iVar1 == 1)) {
  sub_FFF1D84D((short *)&DAT_fff8b586);
 }
 if ((DAT_0000c0d9 == 0x8c) && (iVar1 = sub_FFF4B324(), iVar1 == 1)) {
  sub_FFF1D84D((short *)&DAT_fff8b596);
  uVar12 = (uint)DAT_0000d61c;
  iVar1 = sub_FFF4B45C();
  if (uVar12 == iVar1 - 1U) {
   sub_FFF1D84D((short *)&DAT_fff8b5a2);
  }
 }
 if (0x24 < DAT_0000c0d9) {
  sub_FFF1D84D((short *)&DAT_fff8b5aa);
  if (DAT_0000c0d9 != 0x29) {
   sub_FFF1D84D((short *)&DAT_fff8b64a);
  }
  if (((((DAT_0000c0d9 == 0x72) || (DAT_0000c0d9 == 0x73)) || (DAT_0000c0d9 == 0x34)) ||
    (DAT_0000c0d9 == 0x35)) && (DAT_00011c58 != '\0')) {
   sub_FFF1D84D((short *)&DAT_fff8b676);
  }
 }
 if ((DAT_0000c0d9 == 0x7d) && (iVar1 = sub_FFF5592B(), iVar1 != 0)) {
  sub_FFF1D84D((short *)&DAT_fff8b682);
 }
 if (((DAT_0000c0d9 == 0x26) && ((&DAT_fff81d21)[(uint)DAT_0000341e * 0x20] == '\x02')) &&
  (iVar1 = sub_FFF5592B(), iVar1 != 0)) {
  sub_FFF1D84D((short *)&DAT_fff8b692);
 }
 if ((DAT_0000c0d9 == 0xab) && (bVar7 = sub_FFF2D924(), bVar7)) {
  sub_FFF1D84D((short *)&DAT_fff8b69a);
 }
 if (((DAT_0000c0d9 == 6) || (DAT_0000c0d9 == 5)) || (DAT_0000c0d9 == 3)) {
  sub_FFF1D84D((short *)&DAT_fff8b6aa);
  if (DAT_0000c0d9 == 5) {
   psVar3 = (short *)&DAT_fff8b76a;
  }
  else {
   if (DAT_0000c0d9 != 3) goto LAB_fff1e743;
   psVar3 = (short *)&DAT_fff8b78a;
  }
  sub_FFF1D84D(psVar3);
 }
LAB_fff1e743:
 if (DAT_00003462 != '\x01') {
  sub_FFF1D84D((short *)&DAT_fff8b7a2);
 }
 cVar8 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 cVar8 = sub_FFF1A920(DAT_0000d5e9,(int)cVar8,(uint)(DAT_0000d5f2 >> 4));
 if (cVar8 == -1) {
  sub_FFF1D84D((short *)&DAT_fff8b7aa);
 }
 if ((DAT_0000d5a9 & 0x40) != 0) {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8b7b2);
 }
 if (DAT_0000c0d9 == 8) {
  sub_FFF1D84D((short *)&DAT_fff8b7d6);
 }
 if ((DAT_0000d5a8 & 8) != 0) {
  sub_FFF1D84D((short *)&DAT_fff8b7de);
 }
 if (DAT_0000c0d9 == 0xb) {
  sub_FFF1D84D((short *)&DAT_fff8b7ea);
  ppuVar2 = &PTR_DAT_fff8b866;
  if ((DAT_0000c101 & 4) != 0) {
   cVar8 = sub_FFF11D35();
   if (cVar8 != '\0') {
    sub_FFF1D84D((short *)&DAT_fff8c286);
   }
   ppuVar2 = (undefined **)&DAT_fff8b86e;
  }
  sub_FFF1D84D((short *)ppuVar2);
 }
 if (DAT_0000c0d9 == 0xc) {
  sub_FFF1D84D((short *)&DAT_fff8b87e);
 }
 if ((DAT_0000d7c5 & 0x80) != 0) {
  sub_FFF1D84D((short *)&DAT_fff8b8f6);
 }
 if (DAT_0000bf33 != '\0') {
  sub_FFF1D84D((short *)&DAT_fff8b946);
  bVar7 = sub_FFF5A82B();
  if (bVar7) {
   sub_FFF1D84D((short *)&DAT_fff8b966);
  }
  if (DAT_0000c0d9 == 0x24) {
   cVar8 = sub_FFF11D35();
   if (cVar8 != '\0') {
    sub_FFF1D84D((short *)&DAT_fff8c286);
   }
   sub_FFF1D84D((short *)&DAT_fff8b97e);
  }
 }
 cVar8 = sub_FFF435AA();
 if (cVar8 != '\0') {
  sub_FFF1D84D((short *)&PTR_DAT_fff8b9ca);
 }
 iVar1 = sub_FFF4B324();
 if (iVar1 == 1) {
  sub_FFF1D84D((short *)&DAT_fff8ba72);
 }
 if ((DAT_0000d60e & 0x80) != 0) {
  psVar3 = (short *)&DAT_fff8bac2;
  if ((DAT_0000d60e & 0x40) != 0) {
   psVar3 = (short *)&DAT_fff8ba7e;
  }
  sub_FFF1D84D(psVar3);
 }
 if (((DAT_0000a85e & 0x80) != 0) && (sub_FFF1D84D((short *)&DAT_fff8bb02), DAT_0000c0d9 == 0x11))
 {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8bb0e);
 }
 if ((DAT_00008ce1 != '\0') && (DAT_0000c0d9 == 0x12)) {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8bb1a);
 }
 if (DAT_0000c0d9 == 0x13) {
  sub_FFF1D84D((short *)&DAT_fff8bb26);
 }
 bVar7 = sub_FFF68830();
 if ((bVar7) && (sub_FFF1D84D((short *)&DAT_fff8bb2e), DAT_0000c0d9 == 0xe)) {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8bb3e);
 }
 if (DAT_0000c0d9 == 0xf) {
  sub_FFF1D84D((short *)&DAT_fff8bb4a);
 }
 if ((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) {
  iVar1 = sub_FFF6BEAA();
  if (iVar1 == 0) {
   iVar1 = sub_FFF6BECB();
   if (iVar1 == 0) goto LAB_fff1e986;
   psVar3 = (short *)&DAT_fff8bb66;
  }
  else {
   psVar3 = (short *)&DAT_fff8bb52;
  }
  sub_FFF1D84D(psVar3);
 }
LAB_fff1e986:
 if (((DAT_00008d98 & 0x80) != 0) && (DAT_0000c0d9 == 0x19)) {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8bb7a);
 }
 if (DAT_0000af79 != '\0') {
  sub_FFF1D84D((short *)&DAT_fff8bb9e);
 }
 if ((DAT_0000da92 & 0x80) != 0 || (DAT_00008912 & 0x80) != 0) {
  sub_FFF1D84D((short *)&DAT_fff8bbae);
 }
 iVar1 = sub_FFF36DD6();
 if (iVar1 != 0) {
  bVar9 = sub_FFF36DC8();
  if (bVar9 == 2) {
   cVar8 = sub_FFF11D35();
   if (cVar8 != '\0') {
    sub_FFF1D84D((short *)&DAT_fff8c286);
   }
   ppuVar2 = &PTR_DAT_fff8bc7e;
  }
  else {
   ppuVar2 = (undefined **)&DAT_fff8be22;
  }
  sub_FFF1D84D((short *)ppuVar2);
 }
 psVar3 = (short *)&DAT_fff8bc76;
 if ((DAT_0000c101 & 0x80) == 0) {
LAB_fff1ea6b:
  sub_FFF1D84D(psVar3);
 }
 else {
  sub_FFF1D84D((short *)&DAT_fff8bbba);
  if (((DAT_0000c101 & 0x7f) >> 3 & 3) == 2) {
   psVar3 = (short *)&DAT_fff8bc2a;
   goto LAB_fff1ea6b;
  }
  if ((DAT_0000d408 & 0x40) != 0) {
   psVar3 = (short *)&DAT_fff8bc46;
   goto LAB_fff1ea6b;
  }
  if (DAT_0000bf33 != '\0') {
   psVar3 = (short *)&DAT_fff8bc62;
   goto LAB_fff1ea6b;
  }
 }
 if (DAT_000008ac != '\0') {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8bf2a);
 }
 if (DAT_0000c0d9 == 0x17) {
  sub_FFF1D84D((short *)&DAT_fff8bf3a);
 }
 bVar7 = sub_FFF3E4C5();
 if (bVar7) {
  cVar8 = sub_FFF11D35();
  if (cVar8 != '\0') {
   sub_FFF1D84D((short *)&DAT_fff8c286);
  }
  sub_FFF1D84D((short *)&DAT_fff8bf42);
 }
 iVar1 = sub_FFF3BD44(DAT_0000c0d9);
 if (iVar1 != 0) {
  sub_FFF1D84D((short *)&PTR_DAT_fff8b51e);
 }
 if ((DAT_0000d408 & 0x80) != 0) {
  sub_FFF1D84D((short *)&DAT_fff8bf8a);
 }
 cVar8 = sub_FFF05B29();
 if (cVar8 != '\0') {
  sub_FFF1D84D((short *)&DAT_fff8bfba);
 }
 bVar7 = sub_FFF68CB4();
 if (bVar7) {
  sub_FFF1D84D((short *)&DAT_fff8c24a);
 }
 iVar1 = sub_FFF6B192();
 if (iVar1 == 0) {
  sub_FFF1D84D((short *)&DAT_fff8c252);
 }
 iVar1 = sub_FFF3BDDB(DAT_0000c0d9);
 if (iVar1 != 0) {
  sub_FFF1D84D((short *)&DAT_fff8c25e);
 }
 iVar1 = sub_FFF4DDEF();
 if (iVar1 == 1) {
  sub_FFF1D84D((short *)&DAT_fff8c26a);
 }
 cVar8 = sub_FFF57C7C(3);
 if ((cVar8 != '\0') || (cVar8 = sub_FFF57C7C(4), cVar8 != '\0')) {
  sub_FFF1D84D((short *)&DAT_fff8c272);
 }
 if (DAT_0000b1f0 == '\x02') {
  sub_FFF1D84D((short *)&DAT_fff8c27a);
 }
LAB_fff1eb6f:
 if ((DAT_0000ab08 == 0x30) || (DAT_0000ab08 == 0x31)) {
  if (DAT_00003418 == 0) {
   sub_FFF1D874();
  }
  else {
   puVar10 = &DAT_0000b1e4;
   puVar4 = &DAT_0000ab0b;
   for (iVar1 = 3; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar4 = *puVar10;
    puVar4 = puVar4 + 1;
    puVar10 = puVar10 + 1;
   }
  }
 }
 uVar5 = sub_FFF1D825(DAT_00003418);
 sub_FFF05BD0((byte)uVar5);
 return;
}

