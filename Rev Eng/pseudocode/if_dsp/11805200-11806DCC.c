/* @@ 0x11805200 sub_11805200 | 176B | ghidra | callers(1): sub_118052B0 */
void sub_11805200(void)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 int iVar7;
 undefined *puVar8;
 uVar6 = 0;
 do {
  bVar1 = false;
  uVar5 = uVar6 * 0x10000;
  sub_118140C4(uVar5,0x10000);
  bVar2 = true;
  iVar3 = uVar5 + 0x20000;
  iVar7 = 0x100;
  while( true ) {
   uVar4 = 0x100;
   puVar8 = &DAT_11816d68;
   if (bVar1) {
    iVar3 = sub_11813D00(iVar3,&DAT_11816d68,0x100);
   }
   if (bVar2) {
    sub_11813D00(iVar3,puVar8,uVar4);
   }
   bVar2 = false;
   sub_11813EA4(&DAT_11816d68,uVar5,0x100);
   bVar1 = iVar7 != 1;
   if (iVar7 == 1) break;
   iVar3 = uVar5 + 0x20100;
   iVar7 = iVar7 + -1;
   uVar5 = uVar5 + 0x100;
  }
  uVar6 = uVar6 + 1;
 } while (uVar6 < 2);
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11805200-0x118052AC: no pipelined loop, C above gives the right result. The two calls of
 sub_11813D00 with bVar1 / bVar2 are the first call (0x11805244) and the call in the loop (0x11805278, in the
 delay slots of the loop branch): exactly one of them runs per page. The dropped block 0x11805290 is the
 normal exit of the page loop: next block, test, and the branch 0x11805298. The target of that branch is
 0x1180522C (IDA prints 0x1180532C, a wrong decode of the 16-bit instruction). */
uint8_t *page = (uint8_t *)0x11816D68;                      /* 256-byte page buffer */
for (block = 0; block < 2; block++) {
  uint32_t dst = block << 16;                             /* 0x00000, 0x10000 */
  flash_erase_64k(dst, 0x10000);                          /* 0x118140C4 */
  for (i = 0; i < 256; i++) {
    flash_read(dst + 0x20000, page, 0x100);             /* 0x11813D00, staging area */
    flash_program(page, dst, 0x100);                    /* 0x11813EA4 */
    dst += 0x100;
  }
}
return;

/* @@ 0x118052B0 sub_118052B0 | 220B | ghidra | callers(2): sub_11805200, sub_1180538C */
void sub_118052B0(void)
{
 uint uVar1;
 uint uVar2;
 uVar1 = DAT_11816070;
 if (DAT_1182d6ba == '\0') {
  uVar2 = (DAT_11816070 & 0xffff) >> 8;
  (&DAT_11816d68)[uVar2] = (char)DAT_11816070;
  if (uVar2 == 0xff) {
   *(uint *)(pGPIO_REGS + 0x8c) = *(uint *)(pGPIO_REGS + 0x8c) & 0xffbfffff;
   sub_11813EA4(&DAT_11816d68,((uVar1 & 0x7ffffff) >> 0x10) * 0x100 + 0x20000,0x100);
   if ((uVar1 & 0xfffffff) >> 0x1b != 0) {
    DAT_1182d6ba = -1;
    sub_11805200();
    DAT_1182dab0 = 1;
   }
  }
  *(uint *)(pGPIO_REGS + 0x8c) = *(uint *)(pGPIO_REGS + 0x8c) | 0x400000;
 }
 return;
}

/* @@ 0x1180538C sub_1180538C | 52B | ghidra | callers(0):  */
void sub_1180538C(undefined4 param_1)
{
 DAT_11816d08 = DAT_11816070;
 DAT_11816070 = param_1;
 sub_118052B0();
 return;
}

/* @@ 0x118053C0 sub_118053C0 | 40B | ghidra | callers(0):  */
void sub_118053C0(undefined4 param_1)
{
 DAT_11816cfc = DAT_11816064;
 DAT_11816064 = param_1;
 return;
}

/* @@ 0x118053E8 sub_118053E8 | 36B | ghidra | callers(0):  */
void sub_118053E8(undefined4 param_1)
{
 DAT_11816cf8 = DAT_11816060;
 DAT_11816060 = param_1;
 return;
}

/* @@ 0x1180540C sub_1180540C | 312B | ghidra | callers(1): sub_11805544 */
void sub_1180540C(float *param_1,int param_2)
{
 float fVar1;
 if (*(char *)(param_1 + 3) == '\0') {
  param_1[8] = (float)PTR_sub_118094A4_1182d5a8;
  param_1[6] = _LAB_1181601c;
  *(char *)(param_1 + 7) = (char)((_LAB_11816000 & 0x7f) >> 6);
  *(char *)((int)param_1 + 0x1d) = (char)((_LAB_11816000 & 0xff) >> 7);
  *(char *)((int)param_1 + 0x1e) = (char)(_LAB_11816020 >> 8);
  *(undefined1 *)(param_1 + 3) = 1;
 }
 *param_1 = (float)param_2;
 fVar1 = (float)param_2 * 0.5 + 14.5 + 2.8;
 *param_1 = fVar1;
 if (_LAB_11816008 << 8 < 0) {
  *param_1 = fVar1 + 0.5;
 }
 param_1[5] = 3.36312e-42;
 DAT_11816098._1_1_ = DAT_11816098._1_1_ | 1;
 _LAB_11816000 = _LAB_11816000 | 0x180;
 _LAB_11816020 = _LAB_11816020 & 0xffff00ff | 0x4000;
 sub_11804748((int)param_1,1);
 PTR_sub_118094A4_1182d5a8 = sub_11804F34;
 return;
}

/* @@ 0x11805544 sub_11805544 | 100B | ghidra | callers(0):  */
void sub_11805544(uint param_1)
{
 DAT_11816cf4 = DAT_1181605c;
 DAT_1181605c = param_1;
 if ((param_1 & 2) == 0) {
  sub_11804748(0x11816d40,6);
 }
 else {
  sub_1180540C((float *)&DAT_11816d40,(param_1 & 0xff) >> 2);
 }
 return;
}

/* @@ 0x118055A8 sub_118055A8 | 296B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 11805678, 1180567c: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
void sub_118055A8(uint param_1)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 uint in_A5;
 uVar5 = (uint)(char)((byte)DAT_11816058 & 0xf);
 bVar1 = uVar5 == 0xb;
 if (uVar5 < 0xb) {
  if (uVar5 != 10) {
   if (bVar1) goto LAB_11805638;
   bVar1 = 2 < uVar5 - 1;
   if (uVar5 == 0) goto code_r0x11805634;
   param_1 = uVar5 - 4;
   bVar2 = param_1 < 3;
   if (bVar1) {
    in_A5 = uVar5 - 7;
   }
   if (bVar2) {
    param_1 = 1;
   }
   uVar4 = uVar5;
   if (bVar1) {
    uVar4 = (uint)(2 < in_A5);
   }
   if (bVar2) {
    uVar4 = 1;
   }
   if (bVar1) {
    if (uVar4 == 0) {
     param_1 = 2;
    }
    goto LAB_11805644;
   }
  }
  param_1 = 0;
 }
 else {
  uVar4 = uVar5;
  if (!bVar1) {
   uVar4 = (uint)(2 < uVar5 - 0xd);
  }
  if (uVar5 == 0xc) {
   uVar4 = 1;
  }
  if (!bVar1) {
   if (uVar5 == 0xc) {
    param_1 = 2;
   }
   if (uVar4 != 0) goto LAB_11805644;
code_r0x11805634:
   param_1 = 3;
   goto LAB_11805644;
  }
LAB_11805638:
  param_1 = 1;
 }
LAB_11805644:
 bVar1 = 9 < uVar5;
 bVar2 = uVar5 - 10 < 4;
 bVar3 = bVar1 && bVar2;
 if (bVar1) {
  if (!bVar2) {
   bVar1 = uVar5 == 0xf;
  }
  if (uVar5 == 0xe) {
   uVar5 = 0;
   bVar1 = false;
  }
  if (bVar3) {
   uVar5 = 3;
  }
  else if (bVar1) {
   uVar5 = 2;
  }
 }
 else {
          /* WARNING: Switch is manually overridden */
  switch(uVar5) {
  default:
   uVar5 = 1;
   break;
  case 1:
   uVar5 = 0;
   break;
  case 3:
   uVar5 = 2;
  }
 }
 DAT_118190c0 = CONCAT44((&DAT_11822af0)[uVar5],*(undefined4 *)(param_1 * 4 + 0x11822ae0));
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x118055A8-0x118056CC: void dtmf_set_tones(void)
 0x11805678 (CMPEQ 15,A3) reads the OLD A3 = digit, not the word loaded at 0x11805670: that load
 is done only for digit <= 9, the compare matters only for digit >= 10.
 Wrong above: the column switch. The jump table 0x1182DDB4 sends 4, 7 to column 0 and 6, 9 to
 column 2 (the C shows only cases 1 and 3). The argument param_1 does not exist.
 The enable bit b4 of the word is not tested here, nothing is set to zero. */
static const float row_step[4] = { 0.1161667f, 0.1283333f, 0.1420000f, 0.1568333f };
                    /* 0x11822AE0: 697, 770, 852, 941 Hz (value * 6000) */
static const float col_step[4] = { 0.2015000f, 0.2226667f, 0.2461667f, 0.2721667f };
                    /* 0x11822AF0: 1209, 1336, 1477, 1633 Hz */
int d = *(uint32_t *)0x11816058 & 15;   /* 0-9, 10-13 = A-D, 14 = *, 15 = # */
int row, col;
/* 0x118055BA-0x11805640: row */
if (d >= 1 && d <= 3 || d == 10)      row = 0;
else if (d >= 4 && d <= 6 || d == 11) row = 1;
else if (d >= 7 && d <= 9 || d == 12) row = 2;
else                                  row = 3;    /* 0, 13, 14, 15 */
/* 0x11805644-0x118056A4: column */
if (d <= 9) {
  static const uint8_t col_of[10] = { 1, 0, 1, 2, 0, 1, 2, 0, 1, 2 };   /* jump table */
  col = col_of[d];
}
else if (d <= 13) col = 3;
else if (d == 14) col = 0;
else              col = 2;
((float *)0x118190C0)[0] = row_step[row];
((float *)0x118190C0)[1] = col_step[col];

/* @@ 0x118056D0 sub_118056D0 | 312B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 118057b4, 118057b8: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
void sub_118056D0(uint param_1)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar6 = DAT_11816058;
 DAT_11816cf0 = DAT_11816058;
 DAT_11816058 = param_1;
 uVar5 = (uint)(char)((byte)param_1 & 0xf);
 bVar1 = uVar5 == 0xb;
 if (uVar5 < 0xb) {
  if (uVar5 != 10) {
   if (bVar1) goto LAB_11805774;
   bVar1 = 2 < uVar5 - 1;
   if (uVar5 == 0) goto code_r0x11805770;
   param_1 = uVar5 - 4;
   bVar2 = param_1 < 3;
   if (bVar1) {
    uVar6 = uVar5 - 7;
   }
   if (bVar2) {
    param_1 = 1;
   }
   uVar4 = uVar5;
   if (bVar1) {
    uVar4 = (uint)(2 < uVar6);
   }
   if (bVar2) {
    uVar4 = 1;
   }
   if (bVar1) {
    if (uVar4 == 0) {
     param_1 = 2;
    }
    goto LAB_11805780;
   }
  }
  param_1 = 0;
 }
 else {
  uVar6 = uVar5;
  if (!bVar1) {
   uVar6 = (uint)(2 < uVar5 - 0xd);
  }
  if (uVar5 == 0xc) {
   uVar6 = 1;
  }
  if (!bVar1) {
   if (uVar5 == 0xc) {
    param_1 = 2;
   }
   if (uVar6 != 0) goto LAB_11805780;
code_r0x11805770:
   param_1 = 3;
   goto LAB_11805780;
  }
LAB_11805774:
  param_1 = 1;
 }
LAB_11805780:
 bVar1 = 9 < uVar5;
 bVar2 = uVar5 - 10 < 4;
 bVar3 = bVar1 && bVar2;
 if (bVar1) {
  if (!bVar2) {
   bVar1 = uVar5 == 0xf;
  }
  if (uVar5 == 0xe) {
   uVar5 = 0;
   bVar1 = false;
  }
  if (bVar3) {
   uVar5 = 3;
  }
  else if (bVar1) {
   uVar5 = 2;
  }
 }
 else {
          /* WARNING: Switch is manually overridden */
  switch(uVar5) {
  default:
   uVar5 = 1;
   break;
  case 1:
   uVar5 = 0;
   break;
  case 3:
   uVar5 = 2;
  }
 }
 DAT_118190c0 = CONCAT44((&DAT_11822af0)[uVar5],*(undefined4 *)(param_1 * 4 + 0x11822ae0));
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x118056D0-0x11805804: void cmd_62_dtmf(uint32_t word)
 0x118057B4 (CMPEQ 15,A3) reads the OLD A3 = digit: the load of the jump address into A3 at 0x118057AC
 is executed only for digit <= 9, the compare matters only for digit >= 10.
 Wrong above: the column switch. The jump table 0x1182DDDC sends 4, 7 to column 0 and 6, 9 to
 column 2 (the C shows only cases 1 and 3). The enable bit b4 is not tested, nothing is set to zero. */
*(uint32_t *)0x11816CF0 = *(uint32_t *)0x11816058;      /* previous word */
*(uint32_t *)0x11816058 = word;
static const float row_step[4] = { 0.1161667f, 0.1283333f, 0.1420000f, 0.1568333f };
                    /* 0x11822AE0: 697, 770, 852, 941 Hz (value * 6000) */
static const float col_step[4] = { 0.2015000f, 0.2226667f, 0.2461667f, 0.2721667f };
                    /* 0x11822AF0: 1209, 1336, 1477, 1633 Hz */
int d = word & 15;                      /* 0-9, 10-13 = A-D, 14 = *, 15 = # */
int row, col;
/* 0x118056F6-0x11805778: row. C above gives the same result. */
if ((d >= 1 && d <= 3) || d == 10)      row = 0;
else if ((d >= 4 && d <= 6) || d == 11) row = 1;
else if ((d >= 7 && d <= 9) || d == 12) row = 2;
else                                    row = 3;    /* 0, 13, 14, 15 */
/* 0x11805780-0x118057E0: column */
if (d <= 9) {
  static const uint8_t col_of[10] = { 1, 0, 1, 2, 0, 1, 2, 0, 1, 2 };     /* jump table */
  col = col_of[d];
}
else if (d <= 13) col = 3;
else if (d == 14) col = 0;
else              col = 2;
((float *)0x118190C0)[0] = row_step[row];
((float *)0x118190C0)[1] = col_step[col];

/* @@ 0x11805808 sub_11805808 | 56B | ghidra | callers(0):  */
void sub_11805808(void)
{
 int iVar1;
 iVar1 = (DAT_11816054 << 8) >> 0x18;
 if (0x33 < iVar1) {
  iVar1 = 0x33;
 }
 DAT_1182d8d4 = *(undefined4 *)(&DAT_11821488 + iVar1 * 4);
 return;
}

/* @@ 0x11805840 sub_11805840 | 112B | ghidra | callers(0):  */
void sub_11805840(void)
{
 uint uVar1;
 uVar1 = DAT_11816054 & 0x1ff | 0x800;
 c6000_sploopd(3,0);
 c6000_spkernel(1);
 uVar1 = uVar1 | (uVar1 ^ 0xc75) << 0xc;
 DAT_1182d8b8 = 0;
 DAT_1182d8bc = 0;
 if (-1 < (int)(DAT_11816054 << 0x16)) {
  DAT_1182d8b4 = uVar1;
 }
 if ((int)(DAT_11816054 << 0x16) < 0) {
  DAT_1182d8b4 = ~uVar1;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11805840-0x118058AC: void dtcs_encode(void)
 Loop 0x1180586C-0x11805882: SPLOOPD ii = 3, ILC = 12 - 2, so 12 passes: polynomial division of the
 12-bit word by g(x) = 0xC75 = x^11+x^10+x^6+x^5+x^4+x^2+1.
 Registers: B4 = remainder, B7 = 12-bit word, B5 = 0xC75.
 Wrong above: the loop is shown as one line without test and shift. */
uint32_t cmd  = *(uint32_t *)0x11816054;
uint32_t word = (cmd & 0x1FF) | 0x800;      /* 9-bit code + fixed bits 100 */
uint32_t r = word;
for (i = 0; i < 12; i++) {
  if (r & 0x800)
    r ^= 0xC75;
  r <<= 1;
}
/* r = 2 * parity (parity = word * x^11 mod g, 11 bits) */
word |= r << 11;                            /* parity in bits 12-22; code 023 gives 0x763813 */
*(uint32_t *)0x1182D8B8 = 0;
*(uint32_t *)0x1182D8BC = 0;
*(uint32_t *)0x1182D8B4 = (cmd & 0x200) ? ~word : word;     /* ~ changes all 32 bits */

/* @@ 0x118058B0 sub_118058B0 | 208B | ghidra | callers(0):  */
void sub_118058B0(uint param_1,undefined4 param_2,undefined4 param_3,undefined *param_4)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar3 = DAT_11816054;
 DAT_11816cec = DAT_11816054;
 DAT_11816054 = param_1;
 uVar4 = (param_1 & 0xffffff) >> 0x10;
 bVar1 = (uVar3 & 0xffffff) >> 0x10 != uVar4;
 if (bVar1) {
  uVar4 = (uint)(char)((param_1 & 0xffffff) >> 0x10);
  bVar2 = (int)uVar4 < 0x34;
 }
 else {
  bVar2 = true;
 }
 if (!bVar2) {
  uVar4 = 0x33;
 }
 if (bVar1) {
  param_4 = &DAT_11821488;
 }
 if (bVar1) {
  DAT_1182d8d4 = *(undefined4 *)(param_4 + uVar4 * 4 + -((uint)(param_4 + uVar4 * 4) & 3));
 }
 uVar4 = (param_1 & 0x3ff) >> 9;
 uVar5 = param_1 & 0x1ff;
 bVar1 = uVar5 != (uVar3 & 0x1ff);
 bVar2 = uVar4 != (uVar3 & 0x3ff) >> 9;
 if (bVar1) {
  uVar4 = (param_1 & 0x3ff) >> 9;
 }
 if (bVar1 || bVar2) {
  c6000_sploopd(3,0);
  c6000_spkernel(1);
  DAT_1182d8b4 = uVar5 | 0x800 | ((uVar5 | 0x800) ^ 0xc75) << 0xc;
  DAT_1182d8b8 = 0;
  DAT_1182d8bc = 0;
  if (uVar4 != 0) {
   DAT_1182d8b4 = ~DAT_1182d8b4;
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11805944-0x11805978: Golay (23,12) code word of the DTCS code. SPLOOPD ii = 3, ILC = 12 - 2 = 10,
 so 12 passes. Registers: B4 = r, B5 = generator 0xC75, B6 = 0x800, B7 = data.
 The body runs when code or polarity changed. Wrong above: only one of the 12 division steps is shown,
 and it is applied without its condition. */
uint32_t data = (param & 0x1FF) | 0x800;     /* 9 code bits, then the fixed bits 001 (bit 11 set) */
uint32_t r = data;
for (i = 0; i < 12; i++) {                   /* polynomial division, 11 bits remain */
  if (r & 0x800)
    r ^= 0xC75;
  r <<= 1;
}
uint32_t word = (r << 11) | data;            /* bits 0-11 data, 12-22 parity */
dword_1182D8B8 = 0;
dword_1182D8BC = 0;
dword_1182D8B4 = (param >> 9 & 1) ? ~word : word;   /* bit 9: inverted polarity */

/* @@ 0x11805980 sub_11805980 | 40B | ghidra | callers(0):  */
void sub_11805980(undefined4 param_1)
{
 DAT_11816ce8 = DAT_11816050;
 DAT_11816050 = param_1;
 return;
}

/* @@ 0x118059A8 sub_118059A8 | 36B | ghidra | callers(0):  */
void sub_118059A8(undefined4 param_1)
{
 DAT_11816ce4 = DAT_1181604c;
 DAT_1181604c = param_1;
 return;
}

/* @@ 0x118059CC sub_118059CC | 40B | ghidra | callers(0):  */
void sub_118059CC(undefined4 param_1)
{
 DAT_11816ce0 = DAT_11816048;
 DAT_11816048 = param_1;
 return;
}

/* @@ 0x118059F4 sub_118059F4 | 312B | ghidra | callers(0):  */
void sub_118059F4(void)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 uint uVar4;
 DAT_1182d768 = DAT_1182d76c;
 uVar3 = DAT_11816044 & 0xf;
 bVar1 = 8 < uVar3;
 uVar4 = uVar3 - 9;
 bVar2 = uVar4 < 3;
 if (bVar1) {
  uVar4 = uVar3 - 0xc;
 }
 if (bVar1) {
  if (bVar1 && bVar2) {
   DAT_1182d764 = 0;
  }
  else if (1 < uVar4) {
   if (1 < uVar4 && uVar3 - 0xe < 2) {
    DAT_1182d764 = 0;
    DAT_1182d768 = 0x3eb33333;
   }
  }
  else {
   DAT_1182d764 = 0;
   DAT_1182d768 = 0x3e800000;
  }
 }
 else {
          /* WARNING: Switch is manually overridden */
  switch(uVar3) {
  case 0:
   DAT_1182d764 = 0x3f800000;
   break;
  case 1:
   DAT_1182d764 = 0x3f400000;
   break;
  case 2:
   DAT_1182d764 = 0x3f200000;
   break;
  case 3:
   DAT_1182d764 = 0x3f000000;
   break;
  case 4:
   DAT_1182d764 = 0x3ec00000;
   break;
  case 5:
   DAT_1182d764 = 0x3e800000;
   break;
  case 6:
   DAT_1182d764 = 0x3e400000;
   break;
  case 7:
   DAT_1182d764 = 0x3e000000;
   break;
  case 8:
   DAT_1182d764 = 0x3d800000;
  }
 }
 return;
}

/* @@ 0x11805B2C sub_11805B2C | 328B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 11805b94, 11805ba0: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
void sub_11805B2C(uint param_1)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 uint in_B5;
 uVar2 = DAT_11816044;
 DAT_11816cdc = DAT_11816044;
 DAT_11816044 = param_1;
 uVar3 = param_1 & 0xf;
 if ((uVar2 & 0xf) != uVar3) {
  DAT_1182d768 = DAT_1182d76c;
  if (8 < uVar3) {
   in_B5 = uVar3 - 0xc;
  }
  bVar1 = uVar3 - 9 < 3;
  if (8 < uVar3) {
   if (!bVar1) {
    uVar3 = uVar3 - 0xe;
   }
   if (bVar1) {
    DAT_1182d764 = 0;
   }
   else if (!bVar1 && in_B5 < 2) {
    DAT_1182d764 = 0;
    DAT_1182d768 = 0x3e800000;
   }
   else if ((bVar1 || in_B5 >= 2) && uVar3 < 2) {
    DAT_1182d764 = 0;
    DAT_1182d768 = 0x3eb33333;
   }
  }
  else {
          /* WARNING: Switch is manually overridden */
   switch(uVar3) {
   case 0:
    DAT_1182d764 = 0x3f800000;
    break;
   case 1:
    DAT_1182d764 = 0x3f400000;
    break;
   case 2:
    DAT_1182d764 = 0x3f200000;
    break;
   case 3:
    DAT_1182d764 = 0x3f000000;
    break;
   case 4:
    DAT_1182d764 = 0x3ec00000;
    break;
   case 5:
    DAT_1182d764 = 0x3e800000;
    break;
   case 6:
    DAT_1182d764 = 0x3e400000;
    break;
   case 7:
    DAT_1182d764 = 0x3e000000;
    break;
   case 8:
    DAT_1182d764 = 0x3d800000;
   }
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11805B2C-0x11805C74: void cmd_4C_nr_level(uint32_t word)
 Listed reads at 0x11805B94 and 0x11805BA0: C above is right here. The load of the jump address into B4
 (0x11805B8C) is executed only for level <= 8, the subtraction of 14 and the compare only for
 level >= 12, so they never meet. Clean form: */
uint32_t old = *(uint32_t *)0x11816044;
*(uint32_t *)0x11816CDC = old;
*(uint32_t *)0x11816044 = word;
uint32_t level = word & 15;
if ((old & 15) == level)
  return;
static const float mix_tab[9] = { 1.0f, 0.75f, 0.625f, 0.5f, 0.375f, 0.25f, 0.1875f, 0.125f, 0.0625f };
float step = *(float *)0x1182D76C;          /* start value 0.16 */
float mix;                                  /* share of the unprocessed signal */
if (level <= 8) {                           /* jump table 0x1182DE28 */
  mix = mix_tab[level];
} else {
  mix = 0.0f;
  if (level >= 14)      step = 0.35f;     /* 0x3EB33333 */
  else if (level >= 12) step = 0.25f;
}
*(float *)0x1182D764 = mix;
*(float *)0x1182D768 = step;

/* @@ 0x11805C74 sub_11805C74 | 44B | ghidra | callers(0):  */
void sub_11805C74(undefined4 param_1)
{
 DAT_11816cd8 = DAT_11816040;
 DAT_11816040 = param_1;
 return;
}

/* @@ 0x11805CA0 sub_11805CA0 | 40B | ghidra | callers(0):  */
void sub_11805CA0(undefined4 param_1)
{
 DAT_11816cd4 = DAT_1181603c;
 DAT_1181603c = param_1;
 return;
}

/* @@ 0x11805CC8 sub_11805CC8 | 428B | ghidra | callers(0):  */
void sub_11805CC8(void)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 float in_A7;
 float fVar4;
 float fVar5;
 float in_B6;
 uVar2 = (DAT_11816038 & 0xffff) >> 8;
 uVar3 = (DAT_11816038 & 0xffffff) >> 0x10;
 fVar5 = 6.02558e-44;
 bVar1 = 5 < uVar2;
 if (bVar1) {
  fVar5 = (float)uVar2;
  in_B6 = -NAN;
  in_A7 = 0.000115691924;
 }
 if (bVar1) {
  in_B6 = (float)((uint)in_B6 & 0xffff | 0x389a0000);
 }
 fVar4 = 0.0014104965;
 if (bVar1) {
  fVar4 = in_A7 * (float)uVar2 + 0.0007163449;
  if (0x2a < uVar2) {
   fVar4 = in_B6 * fVar5 + 0.0025187;
  }
 }
 DAT_1182d9e8 = fVar4 * 1.82;
 DAT_1182d9f4 = (float)uVar3 * 0.00074401364 + 0.0010700271;
 if (0xaa < uVar3) {
  DAT_1182d9f4 = (float)uVar3 * 0.01040449 - 1.6531549;
 }
 if (0.99999 < DAT_1182d9f4) {
  DAT_1182d9f4 = 0.99999;
 }
 DAT_1182d9f0 = uVar3 == 0xff;
 DAT_1182d9f1 = uVar2 == 0xff;
 DAT_1182d9e4 = DAT_1182d9f4 * 0.8224;
 DAT_1182d9ec = DAT_1182d9e4 * 0.9;
 if ((DAT_11816038 & 3) < 4) {
          /* WARNING: Switch is manually overridden */
  switch(DAT_11816038 & 3) {
  case 0:
   DAT_1182da00 = DAT_1182d9fc;
   break;
  case 1:
   DAT_1182da00 = sub_11815960(DAT_1182d9fc + 0x708,0x960);
   break;
  case 2:
   DAT_1182da00 = sub_11815960(DAT_1182d9fc + 0x4b0,0x960);
   break;
  case 3:
   DAT_1182da00 = sub_11815960(DAT_1182d9fc + 1,0x960);
  }
 }
 else {
  DAT_1182da00 = DAT_1182d9fc;
 }
 return;
}

/* @@ 0x11805E74 sub_11805E74 | 464B | ghidra | callers(0):  */
void sub_11805E74(uint param_1)
{
 float fVar1;
 float fVar2;
 uint uVar3;
 float in_A7;
 float fVar4;
 float in_B5;
 DAT_11816cd0 = DAT_11816038;
 fVar2 = (float)((param_1 & 0xffff) >> 8);
 uVar3 = (param_1 & 0xffffff) >> 0x10;
 if ((uint)fVar2 < 6) {
  fVar4 = 0.0014104965;
 }
 else {
  in_B5 = (float)(uint)fVar2 * 0.000115691924;
  in_A7 = 6.02558e-44;
  fVar4 = 0.0007163449;
 }
 fVar1 = fVar2;
 if (0x2a < (uint)fVar2) {
  fVar1 = (float)(uint)fVar2;
  in_A7 = 7.377669e-05;
 }
 if ((uint)fVar2 >= 6) {
  fVar4 = fVar4 + in_B5;
 }
 if (0x2a < (uint)fVar2) {
  fVar4 = in_A7 * fVar1 + 0.0025187;
 }
 DAT_1182d9e8 = fVar4 * 1.82;
 DAT_1182d9f4 = (float)uVar3 * 0.00074401364 + 0.0010700271;
 if (0xaa < uVar3) {
  DAT_1182d9f4 = (float)uVar3 * 0.01040449 - 1.6531549;
 }
 if (0.99999 < DAT_1182d9f4) {
  DAT_1182d9f4 = 0.99999;
 }
 DAT_1182d9f0 = uVar3 == 0xff;
 DAT_1182d9f1 = fVar2 == 3.57331e-43;
 DAT_1182d9e4 = DAT_1182d9f4 * 0.8224;
 DAT_1182d9ec = DAT_1182d9e4 * 0.9;
 DAT_11816038 = param_1;
 if ((param_1 & 3) < 4) {
          /* WARNING: Switch is manually overridden */
  switch(param_1 & 3) {
  case 0:
   DAT_1182da00 = DAT_1182d9fc;
   break;
  case 1:
   DAT_1182da00 = sub_11815960(DAT_1182d9fc + 0x708,0x960);
   break;
  case 2:
   DAT_1182da00 = sub_11815960(DAT_1182d9fc + 0x4b0,0x960);
   break;
  case 3:
   DAT_1182da00 = sub_11815960(DAT_1182d9fc + 1,0x960);
  }
 }
 else {
  DAT_1182da00 = DAT_1182d9fc;
 }
 return;
}

/* @@ 0x11806044 sub_11806044 | 44B | ghidra | callers(0):  */
void sub_11806044(undefined4 *param_1)
{
 *param_1 = 0;
 *(undefined2 *)(param_1 + 1) = 0;
 param_1[10] = 0;
 param_1[2] = 0;
 param_1[3] = 0;
 param_1[4] = 0;
 param_1[5] = 0;
 *(undefined8 *)(param_1 + 6) = 0;
 *(undefined8 *)(param_1 + 8) = 0;
 *(undefined1 *)(param_1 + 0xb) = 0;
 *(undefined1 *)((int)param_1 + 6) = 0;
 return;
}

/* @@ 0x11806070 sub_11806070 | 216B | ghidra | callers(1): sub_11806148 */
void sub_11806070(undefined4 *param_1,uint param_2,uint param_3)
{
 undefined4 uStack_c;
 int iStack_8;
 if (*(char *)((int)param_1 + 6) != '\0') {
  c6000_sploopw(1,0xc);
  c6000_spkernel(0);
 }
 if (param_2 < 0xbe && param_2 != 0) {
  *(undefined1 *)((int)param_1 + 6) = 1;
  sub_11813D00(((param_3 & 3) + (param_2 + 0x3fffffff) * 4) * 8 + 0x40000,(undefined1 *)&uStack_c,
        8);
  *param_1 = uStack_c;
  *(short *)(param_1 + 1) = (short)(iStack_8 << 2);
  param_1[4] = 0;
  DAT_11818a58 = 0;
  DAT_11818a5c = 0;
  param_1[10] = 0xfffffffe;
  param_1[2] = 0;
  param_1[3] = 0;
  *(undefined8 *)(param_1 + 6) = 0;
  *(undefined8 *)(param_1 + 8) = 0;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11806080-0x1180609A: SPLOOPW ii = 1, runs while A0 != 0. The flag is loaded once, before the loop, and
 the body only compares the register copy (B4) with 1; the body has no load and no store. It is a wait loop
 on a variable that was not declared volatile:
 flag 0: skipped; flag other than 0 and 1: left after the first test; flag 1: would never end.
 Flag 1 is not seen here in practice: audio_frame_process clears it in every frame (0x1180F7A0), and commands
 run after the frame in the same thread. Wrong above: the condition of the loop is missing. */
int8_t busy = *((int8_t *)player + 6);
while (busy == 1)
  ;
/* 0x118060A0-0x11806146: C above is right here. In plain form: */
if (phrase == 0 || phrase >= 0xBE)
  return;
*((int8_t *)player + 6) = 1;
flash_read(0x40000 + ((phrase - 1) * 4 + (language & 3)) * 8, entry, 8);   /* sub_11813D00 */
/* player: +0 = entry[0], +4 = (int16)(entry[1] * 4), +0x10 = 0, +0x28 = -2, +8 = +0xC = 0,
 8-byte caches +0x18 and +0x20 = 0; ADPCM state 0x11818A58 and 0x11818A5C = 0 */

/* @@ 0x11806148 sub_11806148 | 236B | ghidra | callers(0):  */
void sub_11806148(uint param_1)
{
 bool bVar1;
 undefined4 *puVar2;
 uint uVar3;
 puVar2 = DAT_1182da9c;
 DAT_11816ccc = DAT_11816034;
 DAT_11816034 = param_1;
 if ((param_1 & 0x3fffff) >> 8 == 0) {
  *DAT_1182da9c = 0;
  *(undefined2 *)(puVar2 + 1) = 0;
  puVar2[10] = 0;
  puVar2[2] = 0;
  puVar2[3] = 0;
  puVar2[4] = 0;
  puVar2[5] = 0;
  *(undefined8 *)(puVar2 + 6) = 0;
  *(undefined8 *)(puVar2 + 8) = 0;
  *(undefined1 *)(puVar2 + 0xb) = 0;
  *(undefined1 *)((int)puVar2 + 6) = 0;
 }
 if (*(short *)(puVar2 + 1) == 0) {
  bVar1 = (DAT_11816034 & 0xff) != (uint)DAT_1182d6b9;
  if (bVar1) {
   DAT_1182d6b9 = (byte)DAT_11816034;
  }
  if (bVar1) {
   DAT_1181627c = (float)(DAT_11816034 & 0xff) * 0.003921569;
  }
  uVar3 = (DAT_11816034 >> 0x16 & 2) + (DAT_11816034 >> 0x16 & 1);
  if (uVar3 == 2) {
   uVar3 = 3;
  }
  sub_11806070(puVar2,(DAT_11816034 & 0x3fffff) >> 8,uVar3);
  *(undefined1 *)(DAT_1182da9c + 0xb) = 0;
 }
 return;
}

/* @@ 0x11806234 sub_11806234 | 92B | ghidra | callers(0):  */
void sub_11806234(float *param_1,float param_2,float param_3)
{
 param_1[3] = -1.0;
 param_1[2] = param_3;
 if (1e-06 <= ABS(param_2)) {
  *param_1 = param_2;
  param_1[5] = -0.1;
  param_1[4] = -1.0;
 }
 else {
  param_1[5] = 0.1;
 }
 return;
}

/* @@ 0x11806290 sub_11806290 | 228B | ghidra | callers(0):  */
void sub_11806290(uint param_1)
{
 float fVar1;
 DAT_11816cc8 = DAT_11816030;
 DAT_11816264 = 0x3d800000;
 if ((param_1 & 0xff00) == 0) {
  DAT_11816264 = 0;
 }
 DAT_11816268 = 0xbf800000;
 DAT_11816030 = param_1;
 fVar1 = sub_11815DE0((float)((param_1 & 0xffffff) >> 0x10) * 10.0,8000.0);
 if (1e-06 <= ABS(fVar1)) {
  DAT_11816270 = 0xbdcccccd;
  DAT_1181626c = 0xbf800000;
  DAT_1181625c = fVar1;
 }
 else {
  DAT_11816270 = 0x3dcccccd;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11806304-0x11806310: C above is right here: the MPYSP at 0x11806304 (it multiplies by the old B4 = 10.0,
 not by the 8000.0 that follows) ends during the call at 0x1180630C, so SPDP at 0x11806310 reads the result
 of the division. In plain form: */
float f = float_div((float)((cmd >> 16) & 0xFF) * 10.0f, 8000.0f);    /* cycles per sample at 8 kHz */
if (fabs((double)f) >= 1e-6) {
  *(float *)0x1181625C = f;
  *(float *)0x11816270 = -0.1f;       /* envelope step */
  *(float *)0x1181626C = -1.0f;       /* envelope start */
} else {
  *(float *)0x11816270 = 0.1f;        /* fade out */
}
/* set before the division: *(float *)0x11816264 = (cmd & 0xFF00) ? 0.0625f : 0.0f (duration step),
 *(float *)0x11816268 = -1.0f (duration counter) */

/* @@ 0x11806374 sub_11806374 | 32B | ghidra | callers(0):  */
void sub_11806374(float *param_1,uint param_2)
{
 *param_1 = (float)param_2 * 0.003921569;
 return;
}

/* @@ 0x11806394 sub_11806394 | 92B | ghidra | callers(0):  */
void sub_11806394(uint param_1)
{
 DAT_11816cc4 = DAT_1181602c;
 DAT_1181602c = param_1;
 DAT_11816278 = (float)((param_1 & 0xffffff) >> 0x10) * 0.003921569;
 DAT_11816274 = (float)((param_1 & 0xffff) >> 8) * 0.003921569;
 return;
}

/* @@ 0x118063F0 sub_118063F0 | 40B | ghidra | callers(0):  */
void sub_118063F0(undefined4 param_1)
{
 DAT_11816cc0 = _LAB_11816028;
 _LAB_11816028 = param_1;
 return;
}

/* @@ 0x11806418 sub_11806418 | 44B | ghidra | callers(0):  */
void sub_11806418(undefined4 param_1)
{
 DAT_11816cbc = _LAB_11816024;
 _LAB_11816024 = param_1;
 return;
}

/* @@ 0x11806444 sub_11806444 | 40B | ghidra | callers(0):  */
void sub_11806444(undefined4 param_1)
{
 DAT_11816cb8 = _LAB_11816020;
 _LAB_11816020 = param_1;
 return;
}

/* @@ 0x1180646C sub_1180646C | 52B | ghidra | callers(0):  */
void sub_1180646C(int param_1)
{
 bool bVar1;
 DAT_11816cb4 = _LAB_1181601c;
 bVar1 = param_1 != _LAB_1181601c;
 _LAB_1181601c = param_1;
 if (bVar1) {
  sub_11803F30();
 }
 return;
}

/* @@ 0x118064A0 sub_118064A0 | 184B | ghidra | callers(0):  */
void sub_118064A0(void)
{
 float *pfVar1;
 uint uVar2;
 undefined4 *puVar3;
 uint uVar4;
 uint uVar5;
 uVar4 = (uint)_LAB_11816018 & 0xff;
 uVar2 = ((uint)_LAB_11816018 & 0xffff) >> 8;
 uVar5 = ((uint)_LAB_11816018 & 0xfffff) >> 0x10;
 puVar3 = _LAB_11816018;
 if (uVar4 != DAT_1182d73c) {
  puVar3 = (undefined4 *)0x40000000;
  DAT_1182d730 = (float)(0xff - uVar4) * 0.015686275 + 2.0;
 }
 if (uVar2 != DAT_1182d738) {
  puVar3 = &DAT_11817c40;
 }
 pfVar1 = (float *)(puVar3 + uVar2);
 if (uVar2 != DAT_1182d738) {
  puVar3 = (undefined4 *)(1.0 - *pfVar1);
  DAT_11817c38 = CONCAT44(*pfVar1,puVar3);
 }
 if (uVar5 != DAT_1182d740) {
  puVar3 = (undefined4 *)&DAT_118229c8;
 }
 if (uVar5 != DAT_1182d740) {
  DAT_1182d734 = puVar3[uVar5];
 }
 DAT_1182d73c = uVar4;
 DAT_1182d738 = uVar2;
 DAT_1182d740 = uVar5;
 return;
}

/* @@ 0x11806558 sub_11806558 | 208B | ghidra | callers(0):  */
void sub_11806558(uint param_1)
{
 float *pfVar1;
 uint uVar2;
 uint uVar3;
 undefined4 *puVar4;
 undefined4 *puVar5;
 DAT_11816cb0 = _LAB_11816018;
 puVar4 = (undefined4 *)(param_1 & 0xff);
 uVar2 = (param_1 & 0xffff) >> 8;
 uVar3 = (param_1 & 0xfffff) >> 0x10;
 puVar5 = puVar4;
 if (DAT_1182d73c != puVar4) {
  puVar5 = (undefined4 *)(float)(0xff - (int)puVar4);
  DAT_1182d730 = (float)puVar5 * 0.015686275 + 2.0;
 }
 if (DAT_1182d738 != uVar2) {
  puVar5 = &DAT_11817c40;
 }
 pfVar1 = (float *)(puVar5 + uVar2);
 if (DAT_1182d738 != uVar2) {
  puVar5 = (undefined4 *)(1.0 - *pfVar1);
  DAT_11817c38 = CONCAT44(*pfVar1,puVar5);
 }
 if (uVar3 != DAT_1182d740) {
  puVar5 = (undefined4 *)&DAT_118229c8;
 }
 if (uVar3 != DAT_1182d740) {
  DAT_1182d734 = puVar5[uVar3];
 }
 DAT_1182d73c = puVar4;
 DAT_1182d738 = uVar2;
 DAT_1182d740 = uVar3;
 _LAB_11816018 = param_1;
 return;
}

/* @@ 0x11806628 sub_11806628 | 312B | ghidra | callers(3): sub_11806760, sub_11806DCC, sub_11811C2C */
void sub_11806628(void)
{
 float fVar1;
 ulonglong uVar2;
 DAT_1182d5a0 = (_LAB_11816014 & 0xffff) >> 8;
 DAT_1182d5a4 = (float)(DAT_1182d5a0 * -0x800000 + 0x7f800000) * 4.656613e-10;
 DAT_1182d524 = DAT_1182d5a4 * 0.1;
 DAT_1182d59c = DAT_1182d5a4 - 0.21;
 if (0.0 <= DAT_1182d59c) {
  DAT_1182d520 = DAT_1182d59c * 0.65;
 }
 else {
  DAT_1182d520 = 0.0;
 }
 uVar2 = CONCAT44(_LAB_11816014,0x11821e20) & 0xfffffffff;
 _DAT_118160a8 = *(undefined8 *)((int)uVar2 + (int)(uVar2 >> 0x20) * 8);
 fVar1 = sub_11815100(10.0,(float)((double)DAT_1182d5a0 - 170.0) * 0.005882353);
 DAT_1182d538 = fVar1 * 3200.0;
 DAT_1182d53c = sub_11815DE0(1.0,DAT_1182d538);
 return;
}

/* @@ 0x11806760 sub_11806760 | 48B | ghidra | callers(0):  */
void sub_11806760(undefined4 param_1)
{
 DAT_11816cac = _LAB_11816014;
 _LAB_11816014 = param_1;
 sub_11806628();
 return;
}

/* @@ 0x11806790 sub_11806790 | 128B | ghidra | callers(0):  */
void sub_11806790(void)
{
 c6000_sploopd(1,0);
 DAT_118180c0 = 0;
 DAT_11818040 = 0;
 c6000_spkernel(0x20);
 c6000_sploopd(1,0);
 DAT_11818140 = 0;
 DAT_11818148 = 0;
 c6000_spkernel(0x20);
 DAT_1182d778 = 0;
 DAT_1182d770 = 0x3f7ffcb9;
 DAT_1182d74a = 1;
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x118067A8-0x118067C0: SPLOOPD ii = 1, ILC = 12, so 12 + 4 = 16 passes of 2 * 8 bytes.
 Registers: A3 = 0x11818040, B6 = 0x118180C0. Wrong above: only the first store is shown. */
float *weights = (float *)0x11818040;
float *history = (float *)0x118180C0;
for (i = 0; i < 32; i++) {
  history[i] = 0;
  weights[i] = 0;
}
/* 0x118067E0-0x118067EC: SPLOOPD ii = 1, ILC = 4, so 4 + 4 = 8 passes of 16 bytes
 (B6 = even, A3 = odd doublewords). Wrong above: only the first pass is shown. */
float *delay = (float *)0x11818140;
for (i = 0; i < 32; i++)
  delay[i] = 0;                       /* up to 0x118181BF */
*(uint32_t *)0x1182D778 = 0;
*(float *)0x1182D770 = 0.99995f;        /* 0x3F7FFCB9, leakage */
*(int8_t *)0x1182D74A = 1;              /* mode: single filter */

/* @@ 0x11806810 sub_11806810 | 188B | ghidra | callers(0):  */
void sub_11806810(void)
{
 c6000_sploopd(2,0);
 DAT_11818280 = 0;
 DAT_118181c0 = 0;
 _DAT_11818220 = 0;
 _DAT_118182e0 = 0;
 c6000_spkernel(0);
 DAT_11818288 = 0;
 DAT_11818228 = 0;
 DAT_118181c8 = 0;
 DAT_118182e8 = 0;
 c6000_sploopd(1,0);
 DAT_11818340 = 0;
 c6000_spkernel(0x20);
 c6000_sploopd(1,0);
 DAT_11818360 = 0;
 DAT_11818368 = 0;
 c6000_spkernel(0x20);
 DAT_1182d77c = 0;
 DAT_1182d780 = 0;
 DAT_1182d74a = 2;
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11806840-0x11806870: SPLOOPD ii = 2, ILC = 9, so 9 + 2 = 11 passes of 8 bytes, then one more word.
 Registers: A3 = 0x118181C0, B7 = 0x11818220, B6 = 0x11818280, A6 = 0x118182E0 (24 words apart).
 Wrong above: only the first pass is shown, and the four last stores have the address of pass 2
 (they go to word 22, for example 0x11818218). */
for (i = 0; i < 23; i++) {
  ((float *)0x118181C0)[i] = 0;
  ((float *)0x11818220)[i] = 0;
  ((float *)0x11818280)[i] = 0;
  ((float *)0x118182E0)[i] = 0;
}                                       /* word 23 of each area is not cleared */
/* 0x11806880-0x1180688C: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes. A3 = 0x11818340. */
for (i = 0; i < 8; i++)
  ((float *)0x11818340)[i] = 0;
/* 0x118068A2-0x118068B0: SPLOOPD ii = 1, ILC = 4, so 8 passes of 16 bytes. B6 = 0x11818360, A3 = B6 + 8. */
for (i = 0; i < 32; i++)
  ((float *)0x11818360)[i] = 0;       /* up to 0x118183DF */
*(uint32_t *)0x1182D77C = 0;
*(uint32_t *)0x1182D780 = 0;
*(int8_t *)0x1182D74A = 2;              /* mode: both filters */

/* @@ 0x118068CC sub_118068CC | 1252B | ghidra | callers(2): sub_11806DCC, sub_118093A4 */
/* WARNING: C6000 same-packet hazard at 11806a24, 11806a2c, 11806cf0, 11806cf8: an instruction reads
 a register before an earlier write to it takes effect, in its execute packet or while a late
 result is in flight, so this C may be wrong (issues #71, #152) */
void sub_118068CC(byte *param_1,undefined1 param_2)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 byte bVar4;
 bool bVar5;
 undefined1 *puVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 longlong *in_B7;
 bVar4 = *param_1;
 if ((bVar4 & 2) == 0) {
  if ((bVar4 & 1) == 0) {
   param_2 = 0;
  }
  if ((bVar4 & 1) == 0) {
   DAT_1182d74a = param_2;
  }
  if ((bVar4 & 1) != 0) {
   DAT_1182d74c = 0xff;
   c6000_sploopw(1,2);
   c6000_spmask(5);
   c6000_spmask(2);
   c6000_spmask(2);
   DAT_118180c0 = 0;
   DAT_11818040 = 0;
   c6000_spkernel(0);
   c6000_sploopw(2,2);
   c6000_spmask(3);
   c6000_spmask(4);
   DAT_11818148 = 0;
   DAT_11818140 = 0;
   c6000_spkernel(0);
   DAT_1182d778 = 0;
   DAT_1182d770 = 0x3f7ffcb9;
   DAT_1182d74a = 1;
   puVar6 = &LAB_11816010;
   uVar7 = (_LAB_11816010 & 0xffff) >> 8;
   if (uVar7 == 2 || uVar7 == 3) {
    DAT_1182d774 = 0x20;
   }
   else {
    DAT_1182d774 = 8;
   }
   DAT_1182d76c = 0x3e23d70a;
   DAT_1182d768 = (undefined1 *)0x3e23d70a;
   uVar8 = DAT_11816044 & 0xf;
   bVar1 = 8 < uVar8;
   uVar7 = uVar8 - 9;
   bVar2 = uVar7 < 3;
   if (bVar1) {
    uVar7 = uVar8 - 0xc;
   }
   bVar3 = uVar7 < 2;
   if (bVar1) {
    if (bVar2) {
     DAT_1182d764 = 0;
    }
    else {
     uVar8 = uVar8 - 0xe;
     bVar2 = uVar8 < 2;
     bVar5 = !bVar1;
     if (bVar5 || bVar3) {
      puVar6 = (undefined1 *)0x0;
      DAT_1182d764 = 0;
     }
     if ((!bVar5 && !bVar3) && bVar2) {
      uVar8 = 0x3333;
     }
     if (!bVar1 || bVar3) {
      puVar6 = (undefined1 *)((uint)puVar6 & 0xffff | 0x3e800000);
     }
     if ((!bVar5 && !bVar3) && bVar2) {
      DAT_1182d764 = 0;
     }
     if (!bVar1 || bVar3) {
      DAT_1182d768 = puVar6;
     }
     if ((!bVar5 && !bVar3) && bVar2) {
      DAT_1182d768 = (undefined1 *)(uVar8 & 0xffff | 0x3eb30000);
     }
    }
   }
   else {
          /* WARNING: Switch is manually overridden */
    switch(uVar8) {
    case 0:
     DAT_1182d764 = 0x3f800000;
     break;
    case 1:
     DAT_1182d764 = 0x3f400000;
     break;
    case 2:
     DAT_1182d764 = 0x3f200000;
     break;
    case 3:
     DAT_1182d764 = 0x3f000000;
     break;
    case 4:
     DAT_1182d764 = 0x3ec00000;
     break;
    case 5:
     DAT_1182d764 = 0x3e800000;
     break;
    case 6:
     DAT_1182d764 = 0x3e400000;
     break;
    case 7:
     DAT_1182d764 = 0x3e000000;
     break;
    case 8:
     DAT_1182d764 = 0x3d800000;
    }
   }
  }
 }
 else {
  uVar7 = 0xb;
  if ((bVar4 & 1) != 0) {
   uVar7 = 0;
  }
  if ((bVar4 & 1) != 0) {
   in_B7 = &DAT_11818280;
  }
  if ((bVar4 & 1) == 0) {
   DAT_1182d74c = 0;
   c6000_sploopw(1,2);
   c6000_spmask(5);
   c6000_spmask(2);
   DAT_118180c0 = 0;
   DAT_11818040 = 0;
   c6000_spkernel(0);
   c6000_sploopw(2,2);
   c6000_spmask(3);
   c6000_spmask(4);
   DAT_11818148 = 0;
   DAT_11818140 = 0;
   c6000_spkernel(0);
   DAT_1182d778 = 0;
   DAT_1182d74a = 1;
   DAT_1182d768 = (undefined1 *)0x3d4ccccd;
   DAT_1182d76c = 0x3d4ccccd;
   DAT_1182d774 = 0x20;
   DAT_1182d770 = 0x3f7fffac;
  }
  else {
   c6000_sploopd(2,0);
   *in_B7 = (ulonglong)uVar7 << 0x20;
   DAT_118181c0 = 0;
   _DAT_11818220 = (ulonglong)uVar7 << 0x20;
   _DAT_118182e0 = 0;
   c6000_spkernel(0);
   *(undefined4 *)(in_B7 + 1) = 0;
   DAT_11818228 = 0;
   DAT_118181c8 = 0;
   DAT_118182e8 = 0;
   c6000_sploopd(1,0);
   DAT_11818340 = 0;
   c6000_spkernel(0);
   c6000_sploopw(2,2);
   c6000_spmask(3);
   c6000_spmask(4);
   DAT_11818368 = 0;
   DAT_11818360 = 0;
   c6000_spkernel(0);
   DAT_1182d77c = 0;
   DAT_1182d780 = 0;
   DAT_1182d74a = 2;
   uVar9 = 0x3e23d70a;
   DAT_1182d76c = 0x3e23d70a;
   DAT_1182d768 = (undefined1 *)0x3e23d70a;
   uVar8 = DAT_11816044 & 0xf;
   bVar1 = 8 < uVar8;
   uVar7 = uVar8 - 9;
   bVar2 = uVar7 < 3;
   if (bVar1) {
    uVar7 = uVar8 - 0xc;
   }
   bVar3 = uVar7 < 2;
   if (bVar1) {
    if (bVar2) {
     DAT_1182d764 = 0;
    }
    else {
     puVar6 = (undefined1 *)(uVar8 - 0xe);
     bVar2 = puVar6 < (undefined1 *)0x2;
     bVar5 = !bVar1;
     if (bVar5 || bVar3) {
      puVar6 = (undefined1 *)0x0;
      DAT_1182d764 = 0;
     }
     if ((!bVar5 && !bVar3) && bVar2) {
      uVar9 = 0x3333;
     }
     if (!bVar1 || bVar3) {
      puVar6 = (undefined1 *)((uint)puVar6 & 0xffff | 0x3e800000);
     }
     if ((!bVar5 && !bVar3) && bVar2) {
      DAT_1182d764 = 0;
     }
     if (!bVar1 || bVar3) {
      DAT_1182d768 = puVar6;
     }
     if ((!bVar5 && !bVar3) && bVar2) {
      DAT_1182d768 = (undefined1 *)(uVar9 & 0xffff | 0x3eb30000);
     }
    }
   }
   else {
          /* WARNING: Switch is manually overridden */
    switch(uVar8) {
    case 0:
     DAT_1182d764 = 0x3f800000;
     break;
    case 1:
     DAT_1182d764 = 0x3f400000;
     break;
    case 2:
     DAT_1182d764 = 0x3f200000;
     break;
    case 3:
     DAT_1182d764 = 0x3f000000;
     break;
    case 4:
     DAT_1182d764 = 0x3ec00000;
     break;
    case 5:
     DAT_1182d764 = 0x3e800000;
     break;
    case 6:
     DAT_1182d764 = 0x3e400000;
     break;
    case 7:
     DAT_1182d764 = 0x3e000000;
     break;
    case 8:
     DAT_1182d764 = 0x3d800000;
    }
   }
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* A5:A4 and B5:B4 are 0 in all loops. Mode bits: *flags & 1 = noise reduction, & 2 = auto notch.
 SPLOOPW loops: B0 is cleared when the count is reached, the stores of the passes that started
 too early are conditional on B0 and do nothing. */
/* 0x118068F8-0x11806938 (NR only) and 0x11806B48-0x11806B88 (notch only): SPLOOPW ii = 1, 16 passes
 with a store. Registers: A7 = 0x11818040, B6 = 0x118180C0, A6 = 2, 4, .. 32 (counter).
 Wrong above: only the first pass is shown. Blocks 0x1180692A and 0x11806B72 are "if (count reached)
 B0 = 0", the end of the loop. */
for (i = 0; i < 32; i++) {
  ((float *)0x11818040)[i] = 0.0f;            /* weights */
  ((float *)0x118180C0)[i] = 0.0f;            /* history */
}
/* 0x11806940-0x11806974 (NR only) and 0x11806B8C-0x11806BC4 (notch only): SPLOOPW ii = 2, 8 passes of
 16 bytes. Registers: A7 = even, B4 = odd doublewords, A6 = 4, 8, .. 32.
 Blocks 0x1180696A and 0x11806BB6: end of the loop, as above. */
for (i = 0; i < 32; i++)
  ((float *)0x11818140)[i] = 0.0f;            /* delay line, up to 0x118181BF */
/* 0x11806C00-0x11806C28 (both filters): SPLOOPD ii = 2, ILC = 9, so 9 + 2 = 11 passes of 8 bytes, then
 one more word. Registers: A6 = 0x118181C0, B6 = 0x11818220, B7 = 0x11818280, A3 = 0x118182E0.
 Wrong above: only the first pass is shown and the last word has the address of pass 2. */
for (i = 0; i < 23; i++) {
  ((float *)0x118181C0)[i] = 0.0f;
  ((float *)0x11818220)[i] = 0.0f;
  ((float *)0x11818280)[i] = 0.0f;
  ((float *)0x118182E0)[i] = 0.0f;
}                                               /* word 23 of each area is not cleared */
/* 0x11806C2A-0x11806C40: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes */
for (i = 0; i < 8; i++)
  ((float *)0x11818340)[i] = 0.0f;
/* 0x11806C44-0x11806C78: SPLOOPW ii = 2, 8 passes of 16 bytes, same code as 0x11806940.
 Block 0x11806C6E: end of the loop. */
for (i = 0; i < 32; i++)
  ((float *)0x11818360)[i] = 0.0f;            /* up to 0x118183DF */
/* 0x118069DA-0x11806A64 (NR only) and 0x11806CA4-0x11806D30 (both): NR level. C above is right here:
 the load of the jump address is executed only for level <= 8, the subtraction of 14 and the compare
 only for level >= 12, so they never meet. Clean form: */
int level = *(uint32_t *)0x11816044 & 15;
static const float mix_tab[9] = { 1.0f, 0.75f, 0.625f, 0.5f, 0.375f, 0.25f, 0.1875f, 0.125f, 0.0625f };
mix  = (level <= 8) ? mix_tab[level] : 0.0f;    /* 0x1182D764 */
step = 0.16f;                                   /* 0x1182D768, set before */
if (level >= 14)      step = 0.35f;
else if (level >= 12) step = 0.25f;

/* @@ 0x11806DB0 sub_11806DB0 | 28B | ghidra | callers(0):  */
void sub_11806DB0(void)
{
 DAT_1182d78c = 0x3c;
 PTR_sub_11804F70_1182d784 = sub_11804FA4;
 return;
}

/* @@ 0x11806DCC sub_11806DCC | 1388B | ghidra | callers(0):  */
void sub_11806DCC(uint param_1)
{
 byte bVar1;
 uint uVar2;
 undefined1 *puVar3;
 byte abStack_1c [12];
 DAT_11816ca8 = _LAB_11816010;
 puVar3 = &LAB_11816000;
 uVar2 = _LAB_11816010 & 0xffff;
 _LAB_11816010 = param_1;
 if ((((param_1 & 0xffff) >> 8) - (uVar2 >> 8) & 0xffffff) == 0) goto LAB_11807238;
 DAT_1182d51c = 0x1e0;
 bVar1 = (byte)((_LAB_11816000 & 0x3fff) >> 0xd);
 abStack_1c[0] = (byte)(_LAB_11816000 >> 0xb) & 2 | bVar1;
 sub_118068CC(abStack_1c,bVar1);
 uVar2 = (*(uint *)(puVar3 + 0x10) & 0xffff) >> 8;
 if (uVar2 < 0x11) {
          /* WARNING: Switch is manually overridden */
  switch(uVar2) {
  case 0:
   PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 1:
   PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 2:
   PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d51c = 0;
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 3:
   PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d51c = 0;
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 4:
   PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118023CC;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 5:
   PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118023CC;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  default:
   goto switchD_11806e78_caseD_6;
  case 10:
   PTR_sub_11804FA4_1182d6b4 = sub_11802590;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 1;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 0xb:
   PTR_sub_11804FA4_1182d6b4 = sub_11802B88;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 0xc:
   PTR_sub_11804FA4_1182d6b4 = sub_11802B88;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 0xd:
   PTR_sub_11804FA4_1182d6b4 = sub_11802B88;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 0xf:
   PTR_sub_11804FA4_1182d6b4 = sub_11802890;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
   break;
  case 0x10:
   PTR_sub_11804FA4_1182d6b4 = sub_11802B88;
   DAT_1182d78c = 0x3c;
   PTR_sub_11804F70_1182d784 = sub_11804FA4;
   PTR_sub_118094A4_1182d5a8 = sub_118094A4;
   DAT_1182d540 = 0;
   sub_11806628();
   DAT_1182d6ac = 0x3ba3d70a;
  }
 }
 else {
switchD_11806e78_caseD_6:
  PTR_sub_11804FA4_1182d6b4 = sub_118094B4;
  DAT_1182d78c = 0x3c;
  PTR_sub_11804F70_1182d784 = sub_11804FA4;
  PTR_sub_118094A4_1182d5a8 = sub_118094A4;
  DAT_1182d540 = 0;
  sub_11806628();
  DAT_1182d6ac = 0x3ba3d70a;
 }
LAB_11807238:
 uVar2 = (_LAB_11816010 & 0xffffff) >> 0x10;
 if ((DAT_11816ca8 & 0xffffff) >> 0x10 == uVar2) {
  return;
 }
 if (uVar2 < 0x11) {
          /* WARNING: Switch is manually overridden */
  switch(uVar2) {
  case 0:
   PTR_sub_11804FCC_1182d6b0 = sub_11802094;
   break;
  case 1:
   PTR_sub_11804FCC_1182d6b0 = sub_11802094;
   break;
  case 2:
   PTR_sub_11804FCC_1182d6b0 = sub_11800DC8;
   break;
  case 3:
   PTR_sub_11804FCC_1182d6b0 = sub_11800DC8;
   break;
  case 4:
   PTR_sub_11804FCC_1182d6b0 = sub_118011E4;
   break;
  case 5:
   PTR_sub_11804FCC_1182d6b0 = sub_118011E4;
   break;
  default:
   goto override_jmp_11807268_case_6;
  case 10:
   PTR_sub_11804FCC_1182d6b0 = sub_11801494;
   break;
  case 0xb:
   PTR_sub_11804FCC_1182d6b0 = sub_118016EC;
   break;
  case 0xc:
   PTR_sub_11804FCC_1182d6b0 = sub_118016EC;
   break;
  case 0xd:
   PTR_sub_11804FCC_1182d6b0 = sub_118016EC;
   break;
  case 0x10:
   PTR_sub_11804FCC_1182d6b0 = sub_118016EC;
  }
 }
 else {
override_jmp_11807268_case_6:
  PTR_sub_11804FCC_1182d6b0 = sub_11802094;
 }
 return;
}

