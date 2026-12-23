/* @@ 0x0000027C loader_main | 164B | ghidra | callers(0):  */
void loader_main(byte param_1,char param_2)
{
 bool bVar1;
 uint uVar2;
 byte bVar3;
 undefined4 uStack_110;
 byte abStack_10c [264];
 byte local_4 [4];
 local_4[0] = 0;
 abStack_10c[0x104] = 0;
LAB_0000028e:
 do {
  uVar2 = 1;
  bVar1 = false;
  do {
   while( true ) {
    while( true ) {
     do {
      bVar3 = PORT3_PORT;
      if ((bVar3 & 0x10) == 0) {
       WDT_TCSR_WINA = 0xa5ff;
       WDT_TCSR_WINA = 0x5afe;
       WDT_RSTCSR_WINA = 0x5a5f;
       do {
          /* WARNING: Do nothing block with infinite loop */
       } while( true );
      }
      bVar3 = SCI2_SSR;
     } while ((bVar3 & 0x78) == 0);
     if ((bVar3 & 0x60) != 0) break;
     SCI2_SSR = 0xc4;
    }
    bVar3 = SCI2_RDR;
    param_1 = bVar3 ^ param_1 + param_2;
    param_2 = param_2 + '\x01';
    if (param_1 == 0xfe) goto LAB_0000028e;
    if (param_1 == 0xfd) break;
    if (param_1 == 0xff) {
     bVar1 = true;
    }
    else if (uVar2 < 0x105) {
     bVar3 = param_1;
     if (bVar1) {
      bVar3 = param_1 | 0xf0;
     }
     abStack_10c[uVar2 - 1] = bVar3;
     uVar2 = uVar2 + 1;
     bVar1 = false;
    }
    else {
     uVar2 = 1;
    }
   }
  } while (uVar2 < 2);
  uStack_110 = 0x2f3;
  cmd_dispatch((char *)abStack_10c,uVar2,(char *)(abStack_10c + 0x104),local_4);
 } while( true );
}

/* @@ 0x00000320 sci_send_byte | 33B | ghidra | callers(1): cmd_dispatch */
void sci_send_byte(undefined1 param_1)
{
 byte bVar1;
 undefined1 uVar2;
 bVar1 = SCI2_SCR;
 SCI2_SCR = bVar1 & 0xef;
 do {
  bVar1 = SCI2_SSR;
 } while ((bVar1 & 0x80) == 0);
 SCI2_TDR = param_1;
 bVar1 = SCI2_SSR;
 SCI2_SSR = bVar1 & 0x7f;
 do {
  bVar1 = SCI2_SSR;
 } while ((bVar1 & 4) == 0);
 uVar2 = SCI2_RDR;
 bVar1 = SCI2_SCR;
 SCI2_SCR = bVar1 | 0x10;
 return;
}

/* @@ 0x00000341 delay_ms | 24B | ghidra | callers(1): cmd_dispatch */
void delay_ms(int param_1)
{
 undefined *local_4;
 do {
  local_4 = &DAT_0000125c;
  do {
   local_4 = local_4 + -1;
  } while (local_4 != (undefined *)0x0);
  param_1 = param_1 + -1;
 } while (param_1 != 0);
 return;
}

/* @@ 0x00000359 cmd_dispatch | 179B | ghidra | callers(1): loader_main */
void cmd_dispatch(char *param_1,int param_2,char *param_3,byte *param_4)
{
 byte bVar1;
 undefined1 uVar2;
 char cVar3;
 int iVar4;
 byte *pbVar5;
 short sVar6;
 cVar3 = *param_1;
 if (cVar3 == '\0') {
  if (param_2 == 0x105) {
   iVar4 = flash_program_and_verify((int)param_1);
   if (iVar4 != 0) goto LAB_000003bd;
LAB_000003b9:
   uVar2 = 0xfb;
LAB_000003c0:
   sci_send_byte(uVar2);
  }
 }
 else {
  if (cVar3 == '\x01') {
   if (param_2 != 4) {
    return;
   }
   sVar6 = 0;
   pbVar5 = &FLASH_ROM_READ_BASE;
   iVar4 = 0x100000;
   do {
    bVar1 = *pbVar5;
    pbVar5 = pbVar5 + 1;
    sVar6 = sVar6 + (ushort)bVar1;
    iVar4 = iVar4 + -1;
   } while (iVar4 != 0);
   uVar2 = 0xfa;
   if (*(short *)(param_1 + 1) == sVar6) {
    uVar2 = 0xfb;
   }
   sci_send_byte(uVar2);
   goto LAB_000003d0;
  }
  if (cVar3 != '\b') {
   if (cVar3 != '\x0f') {
    return;
   }
   if (param_2 != 3) {
    return;
   }
   if (param_1[1] != '\0') {
    FLASH_FASTAT = 0;
   }
   delay_ms(2000);
   WDT_TCSR_WINA = 0x5aff;
   WDT_TCSR_WINA = 0xa5ff;
   WDT_RSTCSR_WINA = 0x5a5f;
   do {
          /* WARNING: Do nothing block with infinite loop */
   } while( true );
  }
  if (param_2 == 0x105) {
   cVar3 = verify_flash_page((int)param_1,param_3);
   if (cVar3 == '\0') goto LAB_000003b9;
LAB_000003bd:
   uVar2 = 0xfa;
   goto LAB_000003c0;
  }
 }
 bVar1 = *param_4;
 *param_4 = bVar1 + 1;
 if ((byte)(bVar1 + 1) < 0x14) {
  return;
 }
LAB_000003d0:
 *param_4 = 0;
 return;
}

/* @@ 0x0000040C verify_flash_page | 84B | ghidra | callers(1): cmd_dispatch */
char verify_flash_page(int param_1,char *param_2)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 char cVar4;
 puVar2 = (undefined *)
     ((uint)*(byte *)(param_1 + 1) * 0x10000 + (uint)*(byte *)(param_1 + 2) * 0x100 +
      -0x1000000 + (uint)*(byte *)(param_1 + 3));
 cVar4 = '\0';
 uVar3 = 0;
 do {
  if (*(char *)(param_1 + 4 + uVar3) != puVar2[uVar3]) {
   *param_2 = '\x01';
   break;
  }
  uVar3 = uVar3 + 1;
 } while (uVar3 < 0x100);
 if (&UNK_00fffeff < puVar2) {
  if ((*param_2 != '\0') && (iVar1 = (*(code *)0x0)(), iVar1 != 0)) {
   do {
          /* WARNING: Do nothing block with infinite loop */
   } while( true );
  }
  cVar4 = *param_2;
 }
 return cVar4;
}

/* @@ 0x00000460 fcu_reset | 32B | ghidra | callers(1): fcu_wait_ready */
void fcu_reset(void)
{
 int iVar1;
 FCU_FRESETR = 0xcc01;
 iVar1 = 0x286;
 do {
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 FCU_FRESETR = 0xcc00;
 return;
}

/* @@ 0x00000480 fcu_wait_ready | 121B | ghidra | callers(3): fcu_enter_pe_mode, fcu_enter_read_mode, fcu_program_256b */
undefined4 fcu_wait_ready(int param_1)
{
 char cVar1;
 byte bVar2;
 undefined4 uVar3;
 uVar3 = 0;
 if (param_1 == 0) {
LAB_000004a1:
  bVar2 = FCU_FSTATR0;
  if ((((bVar2 & 0x40) != 0) || (bVar2 = FCU_FSTATR0, (bVar2 & 0x20) != 0)) ||
   (bVar2 = FCU_FSTATR0, (bVar2 & 0x10) != 0)) {
   bVar2 = FCU_FSTATR0;
   if (((bVar2 & 0x40) != 0) && (cVar1 = FCU_FSTATR_BASE, cVar1 != '\x10')) {
    FCU_FSTATR_BASE = 0x10;
   }
   FLASH_PE_CMD_BASE = 0x50;
   uVar3 = 1;
  }
 }
 else {
  do {
   bVar2 = FCU_FSTATR0;
   if ((bVar2 & 0x80) != 0) goto LAB_000004a1;
   param_1 = param_1 + -1;
  } while (param_1 != 0);
  fcu_reset();
  uVar3 = 2;
 }
 bVar2 = FCU_FSTATR1;
 if ((bVar2 & 0x80) != 0) {
  fcu_reset();
  uVar3 = 2;
 }
 return uVar3;
}

/* @@ 0x000004F9 fcu_enter_read_mode | 37B | ghidra | callers(1): fcu_program_256b */
undefined4 fcu_enter_read_mode(void)
{
 short sVar1;
 undefined4 uVar2;
 uVar2 = fcu_wait_ready(0x362400);
 FCU_FENTRYR = 0xaa00;
 do {
  sVar1 = FCU_FENTRYR;
 } while (sVar1 != 0);
 FLASH_FASTAT = 2;
 return uVar2;
}

/* @@ 0x0000051E fcu_enter_pe_mode | 31B | ghidra | callers(1): fcu_program_256b */
undefined4 fcu_enter_pe_mode(void)
{
 undefined4 uVar1;
 FCU_FENTRYR = 0xaa00;
 FCU_FENTRYR = 0xaa01;
 FLASH_FASTAT = 1;
 uVar1 = fcu_wait_ready(0);
 return uVar1;
}

/* @@ 0x0000053D fcu_program_256b | 90B | ghidra | callers(1): flash_program_and_verify */
int fcu_program_256b(undefined2 *param_1,undefined2 *param_2)
{
 int iVar1;
 uint local_c;
 local_c = 4;
 iVar1 = fcu_enter_pe_mode();
 if (iVar1 == 0) {
  FLASH_FASTAT = 1;
  FCU_FPROTR = 0x5501;
  FLASH_PE_CMD_BASE = 0xe8;
  FLASH_PE_CMD_BASE = 0x80;
  *param_2 = *param_1;
  for (; local_c < 0x83; local_c = local_c + 1) {
   param_2 = param_2 + 1;
   param_1 = param_1 + 1;
   *param_2 = *param_1;
  }
  FLASH_PE_CMD_BASE = 0xd0;
  iVar1 = fcu_wait_ready(0x1599a);
  if (iVar1 == 0) {
   iVar1 = fcu_enter_read_mode();
  }
 }
 return iVar1;
}

/* @@ 0x00000597 flash_program_and_verify | 85B | ghidra | callers(1): cmd_dispatch */
undefined4 flash_program_and_verify(int param_1)
{
 int iVar1;
 char *pcVar2;
 uint uVar3;
 int iVar4;
 undefined2 *puVar5;
 puVar5 = (undefined2 *)
     ((uint)*(byte *)(param_1 + 1) * 0x10000 + (uint)*(byte *)(param_1 + 2) * 0x100 +
     (uint)*(byte *)(param_1 + 3));
 iVar4 = 999;
 do {
  iVar1 = fcu_program_256b((undefined2 *)(param_1 + 4),puVar5);
  if (iVar1 == 0) {
   uVar3 = 0;
   pcVar2 = (char *)(puVar5 + -0x800000);
   do {
    if (*(char *)(param_1 + 4 + uVar3) != *pcVar2) break;
    uVar3 = uVar3 + 1 & 0xffff;
    pcVar2 = pcVar2 + 1;
   } while (uVar3 < 0x100);
   if (uVar3 == 0x100) {
    return 0;
   }
  }
  else if (iVar1 == 2) {
   return 1;
  }
  iVar4 = iVar4 + -1;
  if (iVar4 == 0) {
   return 1;
  }
 } while( true );
}

