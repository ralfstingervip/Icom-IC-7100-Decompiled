/* @@ 0x11814934 sub_11814934 | 300B | ghidra | callers(1): sub_11814880 */
float sub_11814934(float param_1,undefined4 param_2,undefined4 param_3)
{
 bool bVar1;
 float fVar2;
 uint uVar3;
 float fVar4;
 uint uVar5;
 float fVar6;
 uVar5 = (uint)param_1 & 0x80000000;
 fVar6 = ABS(param_1);
 uVar3 = (uint)ABS(param_1) >> 0x17;
 bVar1 = 0x98 < uVar3;
 if (bVar1) {
  param_1 = (float)(uVar5 | 0x3fc90fdb);
 }
 if (!(bVar1 || uVar3 < 0x72)) {
  fVar2 = param_1 * param_1;
  if (!((bVar1 || uVar3 < 0x72) || fVar6 <= 1.05)) {
   fVar6 = (float)((uint)param_1 & 0x80000000);
   uVar3 = (uint)param_1 >> 0x17 & 0xff;
   if (uVar3 == 0xff) {
    if (((uint)param_1 & 0x7fffff) != 0) {
     fVar6 = NAN;
    }
   }
   else if (uVar3 == 0) {
    fVar6 = (float)((uint)fVar6 | 0x7f800000);
   }
   else if ((uVar3 < 0xfe) && ((uVar3 != 0xfd || (((uint)param_1 & 0x7fffff) == 0)))) {
    fVar6 = (float)(double)((ulonglong)(1.0 / (double)param_1) & 0xfffff00000000000);
   }
   fVar6 = fVar6 * (2.0 - param_1 * fVar6);
   fVar2 = param_1 * fVar6;
   if (bVar1) {
    fVar6 = fVar6 * 1.05;
   }
   fVar6 = sub_11814984(fVar6 * (2.0 - fVar2),1.5707964,param_3,0,uVar5);
   return fVar6;
  }
  fVar4 = fVar2 * fVar2;
  fVar6 = 0.0;
  if (uVar5 != 0) {
   fVar6 = -0.0;
  }
  return fVar6 + (fVar4 * 0.19989301 + fVar2 * -0.3333293 +
          fVar4 * fVar4 * 0.10521499 + fVar2 * fVar4 * -0.14175077 +
         (fVar4 * 0.0023015821 + fVar2 * -0.01394551 + 0.03937088) * fVar4 * fVar4 * fVar4
         + fVar2 * fVar4 * fVar4 * -0.07235669) * param_1 + param_1;
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814934-0x11814980: C above is right here for the early exits:
 |x| < 2^-13 returns x, |x| >= 2^26 (also inf and NaN) returns +-pi/2 with the sign of x. */
uint32_t sign = bits(x) & 0x80000000;
int inv = fabsf(x) > 1.05f;                  /* 0x3F866666, B0 */
float t = x;                                 /* A4 */
/* 0x118148EC-0x11814930 (dropped block, inside sub_11814880): reciprocal, only for |x| > 1.05.
 The factor A9 of atan2f is not used here (A2 = 0). Wrong above: the RCPSP estimate is written out as
 an exact 1.0/x with a mask, and "* 1.05" never happens. */
if (inv) {
  float r = RCPSP(x);                      /* 8-bit hardware estimate */
  r = r * (2.0f - x * r);                  /* two Newton steps */
  t = r * (2.0f - x * r);                  /* t = 1/x */
}
/* 0x11814984-0x11814A2C: polynomial. Same terms as in the C above, z = t*t. */
float z = t * t;
float p = z * (-0.3333293f + z * (0.19989301f + z * (-0.14175077f + z * (0.10521499f
    + z * (-0.07235669f + z * (0.03937088f + z * (-0.01394551f + z * 0.0023015821f)))))));
    /* the machine adds the separate powers of z, so rounding differs slightly */
/* 0x11814A30-0x11814A5C, with the dropped block 0x11814A4C: the last add or subtract.
 Wrong above: the case |x| > 1.05 is a call to a function that does not exist (0x11814984 is this code). */
float y = p * t + t;
if (inv)
  return copysignf(1.5707964f, x) - y;     /* +-pi/2 - atan(1/x) */
return (sign ? -0.0f : 0.0f) + y;

/* @@ 0x11814984 sub_11814984 | 216B | ghidra | callers(0):  */
float sub_11814984(float param_1,float param_2,undefined4 param_3,int param_4,int param_5)
{
 float in_A0;
 int in_A1;
 float fVar1;
 int in_B0;
 if (in_A1 == 0) {
  in_A0 = param_1 * param_1;
 }
 fVar1 = in_A0 * in_A0;
 if (in_B0 == 0) {
  param_2 = 3.1415927;
 }
 fVar1 = (fVar1 * 0.19989301 + in_A0 * -0.3333293 +
     fVar1 * fVar1 * 0.10521499 + in_A0 * fVar1 * -0.14175077 +
     (fVar1 * 0.0023015821 + in_A0 * -0.01394551 + 0.03937088) * fVar1 * fVar1 * fVar1 +
     in_A0 * fVar1 * fVar1 * -0.07235669) * param_1 + param_1;
 if (in_B0 == 0 && param_4 == 0) {
  param_2 = 0.0;
 }
 if (param_5 != 0) {
  param_2 = (float)((uint)param_2 | 0x80000000);
 }
 if (in_B0 == 0) {
  fVar1 = param_2 + fVar1;
 }
 else {
  fVar1 = param_2 - fVar1;
 }
 return fVar1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814984-0x11814A5C: common end of atanf and atan2f (part of sub_11814934, not a function).
 No loop and no old-value read. C above is right here if its unknown inputs are read like this:
  param_1 = A4 = t      in_B0   = inverted     param_2 = B4 = pi/2 (1.5707964)
  param_4 = B6 = 1 bits of the sign of x (atan2f), 0 from atanf
  param_5 = A8 = sign bit of y (atan2f) or of x (atanf)
  in_A1 = 0 on every path that gets a result from here (for A1 = 1 atanf has already returned x or
      +-pi/2, these instructions only run in the delay slots of its return).
 Dropped blocks: 0x118148EC-0x11814930 (division) and 0x1181491C, 0x11814924 belong to the callers, see
 11814880.c (t = small / large) and 11814934.c (t = 1/x); 0x11814988 is simply the rest of this code. */
float z = t * t;
float p = z * (-0.3333293f + z * (0.19989301f + z * (-0.14175077f + z * (0.10521499f
    + z * (-0.07235669f + z * (0.03937088f + z * (-0.01394551f + z * 0.0023015821f)))))));
    /* the machine adds the separate powers of z, so rounding differs slightly */
float a = p * t + t;
float offset = inverted ? 1.5707964f : (x_sign ? 3.1415927f : 0.0f);
if (y_sign)
  offset = -offset;                       /* sets the sign bit, also of 0.0 */
return inverted ? offset - a : offset + a;

/* @@ 0x11814A60 sub_11814A60 | 270B | ghidra | callers(1): sub_11815D80 */
uint * sub_11814A60(uint *param_1,int param_2,uint param_3,uint param_4,int param_5,
         undefined *param_6,undefined4 param_7,undefined *unaff_B10,undefined4 param_9,
         undefined4 param_10,undefined *param_11)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint *puVar4;
 undefined *puVar5;
 undefined *puVar6;
 uint uVar7;
 int iVar8;
 uint *puVar9;
 uint uVar10;
 uint uVar11;
 uint *puVar12;
 int iVar13;
 bVar2 = false;
 uVar10 = (uint)(param_1 == (uint *)0x0);
 puVar4 = param_1;
 if (param_4 == 0 && uVar10 == 0) {
  puVar4 = (uint *)0x0;
 }
 uVar11 = uVar10;
 if (param_4 != 0 || uVar10 != 0) {
  uVar11 = param_4;
 }
 uVar7 = param_3;
 puVar9 = param_1;
 if (param_4 != 0 || uVar10 != 0) {
  puVar12 = (uint *)(uVar11 + param_3 * param_2);
  if (puVar4 == (uint *)0x0) {
   if (unaff_B10 == (undefined *)0x0) {
    param_1 = sub_11815F80((int)puVar12,puVar12);
    bVar1 = false;
    puVar9 = param_1;
    if (param_1 != (uint *)0x0) {
     puVar9 = (uint *)((int)param_1 + param_4);
    }
    bVar2 = puVar9 == (uint *)0x0;
   }
   else {
    param_1 = (uint *)(*(code *)unaff_B10)();
    puVar9 = param_1;
    if (unaff_B10 == (undefined *)0x0) {
     param_1 = sub_11815F80((int)param_1,puVar12);
    }
    if (puVar9 != (uint *)0x0) {
     puVar9 = (uint *)((int)puVar9 + param_4);
    }
    bVar1 = puVar9 == (uint *)0x0;
   }
   if (bVar1) {
    return puVar9;
   }
   if (bVar2) {
    return puVar9;
   }
  }
  if (param_4 != 0) {
   *(int *)((int)puVar9 - DAT_1182dabc) = param_2;
  }
 }
 if (param_11 == (undefined *)0x0) {
  puVar5 = (undefined *)0x0;
 }
 else {
  puVar5 = param_6;
  if (param_11 != (undefined *)0x0) {
   puVar6 = param_11;
   sub_11815F60(param_1,(byte)(param_3 * param_2),uVar7);
   puVar5 = param_11;
   param_11 = puVar6;
  }
  if (param_11 != (undefined *)0x0) {
   puVar5 = (undefined *)0x1;
  }
  if (puVar5 == (undefined *)0x0) {
   return puVar9;
  }
  puVar5 = param_6;
  if (param_6 == (undefined *)0x0) {
   return puVar9;
  }
 }
 iVar8 = param_2;
 if (puVar5 == (undefined *)0x0) {
  iVar8 = 1;
 }
 iVar3 = param_5;
 puVar4 = puVar9;
 if (iVar8 != 0) {
  do {
   bVar2 = false;
   iVar8 = iVar3;
   if (param_5 == 0) {
    bVar1 = false;
    (*(code *)param_6)(puVar4,0,0,0,0);
    bVar2 = param_2 != 1;
    if (iVar3 != 0) {
     iVar8 = param_3 + iVar3;
    }
   }
   else {
    if (param_5 != 0) {
     (*(code *)param_6)(puVar4,iVar3);
    }
    bVar1 = param_2 != 1;
    if (iVar3 != 0) {
     iVar8 = param_3 + iVar3;
    }
   }
   puVar4 = (uint *)(param_3 + (int)puVar4);
   iVar13 = param_2 + -1;
   param_5 = iVar3;
   if (param_2 != 1) {
    param_5 = iVar8;
   }
   param_2 = iVar13;
   iVar3 = iVar8;
  } while ((bVar2) || (bVar1));
 }
 return puVar9;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814A60-0x11814C18 (with the parts 0x11814B6E and 0x11814BE8): no pipelined loop and no old-value read,
 but the C above is hard to use: the branches in delay slots are shown as flags and double calls, the epilogue is
 shown as plain returns. Block 0x11814B88 that Ghidra dropped is in the middle of one execute packet
 (0x11814B7A-0x11814B88) that clears the argument registers of the constructor call.
 Arguments: A4 array, B4 count, A6 size, B6 cookie size, A8 source array, B8 constructor, A10 not used,
 B10 allocation function, A12 and B12 not used, stack: zero-fill flag. */
void *vec_ctor(char *array, int count, int size, int cookie, char *source, void (*ctor)(),
       void *unused1, void *(*alloc)(int), void *unused2, void *unused3, int zero_fill)
{
  int total = size * count;
  if (cookie != 0 || array == NULL) {
    if (array == NULL) {
      array = alloc ? alloc(total + cookie) : operator_new_array(total + cookie);   /* 0x11815F80 */
      if (array != NULL)
        array += cookie;
      if (array == NULL)
        return NULL;
    }
    if (cookie != 0)
      *(int *)(array - dword_1182DABC) = count;
  }
  if (zero_fill)
    memset(array, 0, total);        /* through 0x11815F60 */
  if (ctor == NULL || count == 0)
    return array;
  /* 0x11814B6E-0x11814BE4: count is counted down and tested after the call */
  char *element = array;
  do {
    if (source != NULL) {
      ctor(element, source);      /* copy constructor */
      source += size;
    } else {
      ctor(element, 0, 0, 0, 0, 0, 0, 0, 0);   /* all further argument registers are 0 */
    }
    element += size;
  } while (--count != 0);
  return array;
}

/* @@ 0x11814B6E sub_11814B6E | 122B | ghidra | callers(0):  */
undefined4 sub_11814B6E(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 uint in_A0;
 longlong unaff_A11_A10;
 uint uVar4;
 longlong unaff_A13_A12;
 int iVar5;
 int unaff_A14;
 ulonglong unaff_B11_B10;
 code *pcVar6;
 undefined8 unaff_B13_B12;
 int iVar7;
 do {
  bVar1 = false;
  bVar3 = in_A0 == 0;
  bVar2 = in_A0 != 0;
  pcVar6 = (code *)unaff_B13_B12;
  iVar7 = (int)((ulonglong)unaff_B13_B12 >> 0x20);
  in_A0 = (uint)((ulonglong)unaff_A11_A10 >> 0x20);
  iVar5 = (int)((ulonglong)unaff_A13_A12 >> 0x20);
  if (bVar3) {
   unaff_B11_B10 = unaff_B11_B10 & 0xffffffff00000000;
   bVar2 = false;
   (*pcVar6)(iVar5,0,0,0,0);
   unaff_A13_A12 = (ulonglong)(uint)(unaff_A14 + iVar5) << 0x20;
   unaff_B13_B12 = CONCAT44(iVar7 + -1,pcVar6);
   bVar1 = iVar7 != 1;
   uVar4 = in_A0;
   if (in_A0 != 0) {
    uVar4 = unaff_A14 + in_A0;
   }
   unaff_A11_A10 = (ulonglong)uVar4 << 0x20;
  }
  else {
   if (bVar2) {
    (*pcVar6)(iVar5,in_A0);
   }
   unaff_B13_B12 = CONCAT44(iVar7 + -1,pcVar6);
   unaff_A13_A12 = (ulonglong)(uint)(unaff_A14 + iVar5) << 0x20;
   bVar2 = iVar7 != 1;
   if (in_A0 != 0) {
    unaff_A11_A10 = (ulonglong)(unaff_A14 + in_A0) << 0x20;
   }
  }
  if (iVar7 != 1) {
   in_A0 = (uint)((ulonglong)unaff_A11_A10 >> 0x20);
  }
 } while ((bVar1) || (bVar2));
 return (int)(unaff_B11_B10 >> 0x20);
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814B6E-0x11814BE4: element loop of vec_ctor, see 11814A60.c. No pipelined loop; C above is right but shows only
 four of the eight zero arguments. The dropped block 0x11814B88 is the middle of the packet
 that clears the argument registers (0x11814B7A-0x11814B88), in the delay slots of the call.
 Registers: A13 = element, A11 = source, A14 = size, B13 = count, B12 = constructor.
 (IDA prints "SUB A13, 1, A2" at 0x11814BA8 and 0x11814BC8; the operand is B13, the count.) */
do {
  if (source != NULL) {
    ctor(element, source);                              /* returns to 0x11814BC8 */
    source += size;
  } else {
    ctor(element, 0, 0, 0, 0, 0, 0, 0, 0);              /* returns to 0x11814BA4 */
  }
  element += size;
} while (--count != 0);
/* continues at 0x11814BE8, the return of vec_ctor */

/* @@ 0x11814BE8 sub_11814BE8 | 56B | ghidra | callers(1): sub_11814A60 */
undefined4 sub_11814BE8(void)
{
 undefined8 unaff_B11_B10;
 return (int)((ulonglong)unaff_B11_B10 >> 0x20);
}

/* @@ 0x11814C20 sub_11814C20 | 416B | ghidra | callers(1): sub_118158C0 */
uint * sub_11814C20(int param_1)
{
 bool bVar1;
 uint *puVar2;
 uint uVar3;
 uint uVar4;
 uint *puVar5;
 uint *puVar6;
 int in_A8;
 uint *puVar7;
 undefined **ppuVar8;
 code *pcVar9;
 code *pcVar10;
 uint *puVar11;
 undefined **ppuVar12;
 pcVar10 = (code *)0x0;
 bVar1 = false;
 puVar2 = (uint *)(param_1 + 7);
 ppuVar8 = &PTR_sub_11815FA0_1181cc94;
 if (param_1 != 0) {
  ppuVar8 = (undefined **)PTR_sub_11815FA0_1181cc94;
 }
 puVar7 = (uint *)((uint)puVar2 & 0xfffffff8);
 puVar11 = (uint *)0x0;
 if (param_1 != 0) {
  puVar5 = (uint *)(*(code *)ppuVar8)();
  if (PTR___sysmem_1181cca0 == (undefined *)0x0) {
   ppuVar12 = (undefined **)&DAT_ffffcc98;
   puVar6 = (uint *)PTR___sysmem_1181cca0;
  }
  else {
   if (PTR___sysmem_1181cca0 == (undefined *)0x0) {
    puVar2 = (uint *)0x0;
   }
   else {
    puVar2 = *(uint **)PTR___sysmem_1181cca0;
   }
   puVar5 = (uint *)PTR___sysmem_1181cca0;
   if (puVar2 < puVar7) {
    c6000_sploopw(0xc,4);
    c6000_spmask(1);
    puVar2 = *(uint **)(PTR___sysmem_1181cca0 + 4);
    c6000_spmask(3);
    c6000_spkernel(0);
    puVar5 = puVar2;
   }
   bVar1 = puVar5 != (uint *)0x0;
   ppuVar12 = &PTR_sub_11815FA0_1181cc98;
   puVar6 = puVar5;
  }
  if (puVar6 == (uint *)0x0) {
   ppuVar8 = (undefined **)*ppuVar12;
  }
  if (!bVar1) {
   if (puVar6 != (uint *)0x0) {
    sub_11815B40((undefined *)puVar2,(undefined *)puVar5);
   }
   (*(code *)ppuVar8)();
   return (uint *)0x0;
  }
  puVar11 = puVar6;
  if (puVar6 != (uint *)0x0) {
   sub_11815B40((undefined *)puVar2,(undefined *)puVar5);
  }
  uVar3 = in_A8 - (int)puVar7;
  pcVar9 = (code *)(uVar3 - 8);
  if (uVar3 < 0x10) {
   pcVar9 = (code *)*ppuVar12;
   uVar4 = *puVar11;
  }
  else {
   *(code **)((undefined *)((int)puVar7 + (int)puVar6) + 8) = pcVar9;
   sub_11815AA0((uint *)((undefined *)((int)puVar7 + (int)puVar6) + 8));
   pcVar10 = (code *)*ppuVar12;
   *puVar11 = (uint)puVar7;
   uVar4 = *puVar11;
  }
  *puVar11 = uVar4 | 1;
  if (uVar3 < 0x10) {
   (*pcVar9)();
  }
  else {
   (*pcVar10)();
  }
  puVar11 = puVar11 + 2;
 }
 return puVar11;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814C20-0x11814DA0: void *malloc(int size)
 Block header, 8 bytes: +0 size of the data area (bit 0 = 1: in use), +4 next free block.
 free_list = *0x1181CCA0 (start value __sysmem 0x11826F50; .cinit gives this area the header
 { 0x3FF8, 0 }, so it is one free block from the start). lock = *0x1181CC94, unlock = *0x1181CC98
 (both sub_11815FA0).
 Registers: A10 = need, B6 = block, A8 = block->size, A3 = rest, A11 = result.
 Wrong above: the search loop, and in_A8, which is block->size: the load at 0x11814D28 is in a delay
 slot of the call at 0x11814D00, so its result is there long before 0x11814D34 uses it.
 Dropped blocks: 0x11814CC0 is part of the loop, 0x11814D70 are the delay slots of unlock(). */
uint32_t need = (size + 7) & ~7;
if (size == 0)
  return 0;                           /* without lock */
(*lock)();
block = free_list;
/* 0x11814CA4-0x11814CE0: SPLOOPW ii = 12, one pass of 24 cycles; the pass that is started when B1
 becomes 0 does nothing. First block that is large enough. */
if (block != 0 && block->size < need) {
  do {
    block = block->next;
  } while (block != 0 && block->size < need);
}
if (block == 0) {                       /* 0x11814CF8 */
  (*unlock)();
  return 0;
}
free_list_remove(block);                /* sub_11815B40, call at 0x11814D00 */
rest = block->size - need;              /* 0x11814D34 */
if (rest > 15) {                        /* unsigned; split */
  header *tail = (header *)((char *)block + 8 + need);
  tail->size = rest - 8;
  free_list_insert(tail);             /* sub_11815AA0 */
  block->size = need;
}
block->size |= 1;                       /* in use; done in the delay slots of unlock() */
(*unlock)();
return (char *)block + 8;

/* @@ 0x11814DC0 sub_11814DC0 | 48B | ghidra | callers(0):  */
float sub_11814DC0(float param_1)
{
 float fVar1;
 uint uVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 double dVar6;
 float fVar7;
 fVar7 = param_1 * 0.6931472;
 fVar1 = param_1 * 16.0 + 0.5;
 uVar4 = (uint)fVar1;
 bVar3 = (uint)ABS(fVar7) >> 0x17 < 0x72;
 if (bVar3) {
  param_1 = fVar7 + 1.0;
 }
 uVar2 = (uint)(fVar1 < 0.0);
 if (uVar2 != 0) {
  uVar4 = uVar4 - 1;
 }
 if (bVar3) {
  return param_1;
 }
 if (fVar7 <= 88.72283) {
  fVar1 = (param_1 - (float)(int)uVar4 * 0.0625) - (float)(int)uVar4 * 0.0;
  uVar5 = uVar4 & 3;
  if (uVar5 != 0) {
   uVar5 = uVar5 + 3;
  }
  dVar6 = *(double *)(((uVar4 & 0xf) >> 2) * 8 + 0x1182dac0) * *(double *)(uVar5 * 8 + 0x1182dac0)
  ;
  return (float)((double)CONCAT44(((int)uVar4 >> 4) * 0x100000 + (int)((ulonglong)dVar6 >> 0x20),
                  SUB84(dVar6,0)) *
         ((double)(fRam1182db04 * fVar1 * fVar1 * fVar1 + fRam1182db08 * fVar1 * fVar1 +
             fVar1 * fRam1182db0c) +
         (double)((longlong)(int)uVar2 - (longlong)(int)uVar2 & 0xffffffffffU |
             0x3ff0000000000000)));
 }
 DAT_1181cca4 = 2;
 return 3.4028235e+38;
}

/* @@ 0x11814DF0 sub_11814DF0 | 48B | ghidra | callers(0):  */
float sub_11814DF0(float param_1)
{
 float fVar1;
 uint uVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 double dVar6;
 float fVar7;
 fVar7 = param_1 * 2.3025851;
 fVar1 = param_1 * 53.15085 + 0.5;
 uVar4 = (uint)fVar1;
 bVar3 = (uint)ABS(fVar7) >> 0x17 < 0x72;
 if (bVar3) {
  param_1 = fVar7 + 1.0;
 }
 uVar2 = (uint)(fVar1 < 0.0);
 if (uVar2 != 0) {
  uVar4 = uVar4 - 1;
 }
 if (bVar3) {
  return param_1;
 }
 if (fVar7 <= 88.72283) {
  fVar1 = (param_1 - (float)(int)uVar4 * 0.018814087) - (float)(int)uVar4 * 2.8781494e-07;
  uVar5 = uVar4 & 3;
  if (uVar5 != 0) {
   uVar5 = uVar5 + 3;
  }
  dVar6 = *(double *)(((uVar4 & 0xf) >> 2) * 8 + 0x1182dac0) * *(double *)(uVar5 * 8 + 0x1182dac0)
  ;
  return (float)((double)CONCAT44(((int)uVar4 >> 4) * 0x100000 + (int)((ulonglong)dVar6 >> 0x20),
                  SUB84(dVar6,0)) *
         ((double)(fRam1182db10 * fVar1 * fVar1 * fVar1 + fRam1182db14 * fVar1 * fVar1 +
             fVar1 * fRam1182db18) +
         (double)((longlong)(int)uVar2 - (longlong)(int)uVar2 & 0xffffffffffU |
             0x3ff0000000000000)));
 }
 DAT_1181cca4 = 2;
 return 3.4028235e+38;
}

/* @@ 0x11814E20 sub_11814E20 | 320B | ghidra | callers(4): sub_1180B804, sub_11814DC0, sub_11814DF0, sub_11815100 */
float sub_11814E20(float param_1)
{
 float fVar1;
 uint uVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 double dVar6;
 float fVar7;
 fVar7 = param_1 * 1.0;
 fVar1 = param_1 * 23.08312 + 0.5;
 uVar4 = (uint)fVar1;
 bVar3 = (uint)ABS(fVar7) >> 0x17 < 0x72;
 if (bVar3) {
  param_1 = fVar7 + 1.0;
 }
 uVar2 = (uint)(fVar1 < 0.0);
 if (uVar2 != 0) {
  uVar4 = uVar4 - 1;
 }
 if (bVar3) {
  return param_1;
 }
 if (fVar7 <= 88.72283) {
  fVar1 = (param_1 - (float)(int)uVar4 * 0.043319702) - (float)(int)uVar4 * 1.9966365e-06;
  uVar5 = uVar4 & 3;
  if (uVar5 != 0) {
   uVar5 = uVar5 + 3;
  }
  dVar6 = *(double *)(((uVar4 & 0xf) >> 2) * 8 + 0x1182dac0) * *(double *)(uVar5 * 8 + 0x1182dac0)
  ;
  return (float)((double)CONCAT44(((int)uVar4 >> 4) * 0x100000 + (int)((ulonglong)dVar6 >> 0x20),
                  SUB84(dVar6,0)) *
         ((double)(DAT_1182daf8 * fVar1 * fVar1 * fVar1 + DAT_1182dafc * fVar1 * fVar1 +
             fVar1 * DAT_1182db00) +
         (double)((longlong)(int)uVar2 - (longlong)(int)uVar2 & 0xffffffffffU |
             0x3ff0000000000000)));
 }
 DAT_1181cca4 = 2;
 return 3.4028235e+38;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814F20-0x11814F24: C above is right here: SPDP writes the low word one cycle before the high word and
 ADDDP reads them in the same order, so ADDDP gets the new value. The strange term with uVar2 is
 the constant 1.0 (0x3FF00000:00000000). At 0x11814F3C the second factor is B7:B6 (cross path),
 not A7:A6 as printed. Clean form of the function: */
if (exponent_bits(x) < 0x72)                    /* |x| < 2^-13 */
  return x + 1.0f;
if (x > 88.72283f) {
  errno = 2;                                  /* 0x1181CCA4 */
  return 3.4028235e38f;
}
float t = x * 23.08312f + 0.5f;                 /* 16/ln2 */
int   n = (int)t;
if (t < 0.0f)
  n--;                                        /* round down */
float r  = (x - n * 0.043319702f) - n * 1.9966365e-06f;     /* n * ln2/16 in two parts */
float r2 = r * r;
float r3 = r * r2;
float q  = (0.16673619f * r3 + 0.49999997f * r2) + 0.99999988f * r;     /* 0x1182DAF8.. */
/* 0x1182DAC0: {1, 2^(1/4), 2^(2/4), 2^(3/4), 2^(1/16), 2^(2/16), 2^(3/16)} */
int    lo = n & 3;
double s  = tab[(n >> 2) & 3] * tab[lo ? lo + 3 : 0];
s = add_to_exponent(s, n >> 4);                 /* high word + ((n >> 4) << 20) */
return (float)(s * (1.0 + (double)q));
/* no check for large negative x: below about -708 the exponent wraps */

/* @@ 0x11814F60 sub_11814F60 | 32B | ghidra | callers(0):  */
float sub_11814F60(float param_1)
{
 ulonglong uVar1;
 bool bVar2;
 bool bVar3;
 double dVar4;
 uint uVar5;
 int iVar6;
 ulonglong uVar7;
 double dVar8;
 double dVar9;
 float fVar10;
 uint uVar11;
 float fVar12;
 float fVar13;
 float fVar14;
 dVar4 = (double)param_1;
 uVar7 = (ulonglong)dVar4 & 0x8000000000000000;
 uVar1 = (ulonglong)dVar4 >> 0x34 & 0x7ff;
 if (uVar1 == 0x7ff) {
  if (((ulonglong)dVar4 & 0xfffffffffffff) != 0) {
   uVar7 = 0x7fffffffffffffff;
  }
 }
 else if (uVar1 == 0) {
  uVar7 = uVar7 | 0x7ff0000000000000;
 }
 else if ((uVar1 < 0x7fe) && ((uVar1 != 0x7fd || (((ulonglong)dVar4 & 0xfffffffffffff) == 0)))) {
  uVar7 = (ulonglong)(1.0 / dVar4) & 0xfffff00000000000;
 }
 uVar5 = (uint)(uVar7 >> 0x20);
 dVar8 = (double)(uVar7 & 0xfffe0000ffffffff);
 iVar6 = ((uVar5 & 0x7ffe0000) >> 0x14) - 0x3ff;
 dVar9 = (double)iVar6;
 dVar4 = dVar4 * dVar8 - 1.0;
 uVar5 = (uVar5 & 0xe0000) >> 0x11;
 if (uVar5 != 0) {
  iVar6 = uVar5 - 1;
 }
 if (uVar5 != 0) {
  dVar8 = *(double *)(iVar6 * 8 + 0x1182db20);
 }
 fVar13 = (float)dVar4;
 if (uVar5 == 0) {
  dVar8 = 0.0;
 }
 fVar12 = fVar13 * fVar13;
 fVar14 = (fVar13 * 0.19081688 + -0.25059053 + fVar12 * -0.23028938) * fVar12 * fVar12;
 fVar13 = fVar13 * fVar12 * 0.33331645 + fVar14;
 bVar2 = (uint)ABS(param_1) >> 0x17 == 0;
 bVar3 = 0xfe < (uint)ABS(param_1) >> 0x17;
 if (uVar5 != 0) {
  fVar14 = 4.09291e-41;
 }
 if (bVar3) {
  fVar14 = (float)((uint)fVar14 & 0xffff | 0x42b10000);
 }
 if (bVar3) {
  fVar14 = fVar14 * 1.442695;
 }
 if (bVar2) {
  fVar14 = -126.0;
 }
 uVar5 = -((int)param_1 >> 0x1f);
 if (uVar5 != 0) {
  DAT_1181cca4 = 1.4013e-45;
 }
 uVar11 = (uint)(param_1 == 0.0);
 if (uVar5 == 0) {
  uVar5 = uVar11;
 }
 fVar10 = -3.4028235e+38;
 if (uVar5 != 0) {
  fVar14 = fVar10;
 }
 if (uVar11 != 0) {
  fVar10 = 2.8026e-45;
 }
 if ((!bVar3 && uVar5 == 0) && !bVar2) {
  param_1 = (float)((dVar8 - dVar9 * 0.693147180559945) * 1.4426950408889634 +
           dVar4 * 1.4426950408889634 +
          (double)((fVar13 + fVar12 * -0.5000002) * 1.442695));
 }
 if (uVar11 != 0) {
  DAT_1181cca4 = fVar10;
 }
 if ((bVar3 || uVar5 != 0) || bVar2) {
  param_1 = fVar14;
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814F60-0x11814F7C: float log2f(float x)
 The removed block 0x11814F64 is the branch to 0x11814FB4 (in sub_11814FA0) with its delay slots. They
 are executed: x to double, RCPDP estimate of 1/x cut to 3 mantissa bits, and the scale
 B1:B0 = 0x3FF71547652B82FE = 1.4426950408889634 (1/ln 2). C above is right here, also for the kernel,
 which Ghidra has inlined. For the clean kernel and its special cases see 11814FA0.c: */
return logf_kernel(x, 1.4426950408889634);
/* x = 0 or negative: -3.4028235e38 and errno = 2 or 1; denormal x: -126.0 */

/* @@ 0x11814F80 sub_11814F80 | 32B | ghidra | callers(4): sub_11801DEC, sub_11803EF0, sub_11804824, sub_1180C6D8 */
float sub_11814F80(float param_1)
{
 ulonglong uVar1;
 bool bVar2;
 bool bVar3;
 double dVar4;
 uint uVar5;
 int iVar6;
 ulonglong uVar7;
 double dVar8;
 double dVar9;
 float fVar10;
 uint uVar11;
 float fVar12;
 float fVar13;
 float fVar14;
 dVar4 = (double)param_1;
 uVar7 = (ulonglong)dVar4 & 0x8000000000000000;
 uVar1 = (ulonglong)dVar4 >> 0x34 & 0x7ff;
 if (uVar1 == 0x7ff) {
  if (((ulonglong)dVar4 & 0xfffffffffffff) != 0) {
   uVar7 = 0x7fffffffffffffff;
  }
 }
 else if (uVar1 == 0) {
  uVar7 = uVar7 | 0x7ff0000000000000;
 }
 else if ((uVar1 < 0x7fe) && ((uVar1 != 0x7fd || (((ulonglong)dVar4 & 0xfffffffffffff) == 0)))) {
  uVar7 = (ulonglong)(1.0 / dVar4) & 0xfffff00000000000;
 }
 uVar5 = (uint)(uVar7 >> 0x20);
 dVar8 = (double)(uVar7 & 0xfffe0000ffffffff);
 iVar6 = ((uVar5 & 0x7ffe0000) >> 0x14) - 0x3ff;
 dVar9 = (double)iVar6;
 dVar4 = dVar4 * dVar8 - 1.0;
 uVar5 = (uVar5 & 0xe0000) >> 0x11;
 if (uVar5 != 0) {
  iVar6 = uVar5 - 1;
 }
 if (uVar5 != 0) {
  dVar8 = *(double *)(iVar6 * 8 + 0x1182db20);
 }
 fVar13 = (float)dVar4;
 if (uVar5 == 0) {
  dVar8 = 0.0;
 }
 fVar12 = fVar13 * fVar13;
 fVar14 = (fVar13 * 0.19081688 + -0.25059053 + fVar12 * -0.23028938) * fVar12 * fVar12;
 fVar13 = fVar13 * fVar12 * 0.33331645 + fVar14;
 bVar2 = (uint)ABS(param_1) >> 0x17 == 0;
 bVar3 = 0xfe < (uint)ABS(param_1) >> 0x17;
 if (uVar5 != 0) {
  fVar14 = 4.09291e-41;
 }
 if (bVar3) {
  fVar14 = (float)((uint)fVar14 & 0xffff | 0x42b10000);
 }
 if (bVar3) {
  fVar14 = fVar14 * 0.4342945;
 }
 if (bVar2) {
  fVar14 = -37.929783;
 }
 uVar5 = -((int)param_1 >> 0x1f);
 if (uVar5 != 0) {
  DAT_1181cca4 = 1.4013e-45;
 }
 uVar11 = (uint)(param_1 == 0.0);
 if (uVar5 == 0) {
  uVar5 = uVar11;
 }
 fVar10 = -3.4028235e+38;
 if (uVar5 != 0) {
  fVar14 = fVar10;
 }
 if (uVar11 != 0) {
  fVar10 = 2.8026e-45;
 }
 if ((!bVar3 && uVar5 == 0) && !bVar2) {
  param_1 = (float)((dVar8 - dVar9 * 0.693147180559945) * 0.4342944819032518 +
           dVar4 * 0.4342944819032518 +
          (double)((fVar13 + fVar12 * -0.5000002) * 0.4342945));
 }
 if (uVar11 != 0) {
  DAT_1181cca4 = fVar10;
 }
 if ((bVar3 || uVar5 != 0) || bVar2) {
  param_1 = fVar14;
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814F80-0x11814F9C: float log10f(float x)
 0x11814F84 is a jump into the log kernel (0x11814FB4 in sub_11814FA0) with its delay slots, which
 are executed: x to double, 1/x estimate, scale B1:B0 = 0x3FDBCB7B1526E50E = 0.4342944819032518
 (1/ln 10). It is the start of logf with another scale. C above is right here, except for the names;
 the kernel is written out once more: */
const double scale = 0.4342944819032518;
double r = rcp_estimate((double)x);     /* RCPDP */
r = keep_sign_exponent_and_3_mantissa_bits(r);
int    e   = exponent(r);               /* r = 2^e * (1 + idx/8) */
int    idx = (mantissa_hi(r) >> 17) & 7;
double fd  = (double)x * r - 1.0;
float  f   = (float)fd;
double t   = idx ? table[idx - 1] : 0.0;        /* 0x1182DB20: -ln(1 + idx/8), idx = 1..7 */
float poly = 0.33331645f * f*f*f
     + (0.19081688f * f - 0.25059053f - 0.23028938f * f*f) * f*f*f*f
     - 0.50000018f * f*f;
float result = (float)((t - e * 0.693147180559945) * scale + fd * scale
           + (double)(poly * (float)scale));
int expo = (float_bits(x) >> 23) & 0xFF;
if (expo == 0)                          /* 0 and denormals */
  result = -87.33655f * (float)scale;         /* -37.92978 */
if (expo == 255)                        /* infinity, NaN */
  result = 88.72284f * (float)scale;          /* see note */
if (x is negative or -0.0) {            /* sign bit */
  errno = 1;                          /* 0x1181CCA4, EDOM */
  result = -3.4028235e38f;
}
else if (x == 0) {
  errno = 2;                          /* ERANGE */
  result = -3.4028235e38f;
}
return result;
/* Note: the low half of 88.72284f (0x42B17218) is loaded at 0x11815088 under the OLD A1 = idx,
 the high half at 0x11815090 under the new A1 = (expo == 255). With idx = 0 the low half keeps bits
 of the polynomial, so the value is somewhere in 88.5 .. 89.0 (times scale). C above shows this too. */

/* @@ 0x11814FA0 sub_11814FA0 | 352B | ghidra | callers(3): sub_11814F60, sub_11814F80, sub_11815100 */
float sub_11814FA0(float param_1)
{
 ulonglong uVar1;
 bool bVar2;
 bool bVar3;
 double dVar4;
 uint uVar5;
 int iVar6;
 ulonglong uVar7;
 double dVar8;
 double dVar9;
 float fVar10;
 int in_B0;
 int iVar11;
 uint uVar12;
 ulonglong uVar13;
 double dVar14;
 float fVar15;
 float fVar16;
 float fVar17;
 float fVar18;
 dVar4 = (double)param_1;
 uVar13 = (longlong)in_B0 - (longlong)in_B0 & 0xffffffffff;
 uVar7 = (ulonglong)dVar4 & 0x8000000000000000;
 uVar1 = (ulonglong)dVar4 >> 0x34 & 0x7ff;
 if (uVar1 == 0x7ff) {
  if (((ulonglong)dVar4 & 0xfffffffffffff) != 0) {
   uVar7 = 0x7fffffffffffffff;
  }
 }
 else if (uVar1 == 0) {
  uVar7 = uVar7 | 0x7ff0000000000000;
 }
 else if ((uVar1 < 0x7fe) && ((uVar1 != 0x7fd || (((ulonglong)dVar4 & 0xfffffffffffff) == 0)))) {
  uVar7 = (ulonglong)(1.0 / dVar4) & 0xfffff00000000000;
 }
 dVar14 = (double)(uVar13 | 0x3ff0000000000000);
 uVar5 = (uint)(uVar7 >> 0x20);
 dVar8 = (double)(uVar7 & 0xfffe0000ffffffff);
 iVar11 = (int)uVar13;
 iVar6 = ((uVar5 & 0x7ffe0000) >> 0x14) - 0x3ff;
 dVar9 = (double)iVar6;
 dVar4 = dVar4 * dVar8 -
     (double)((longlong)iVar11 - (longlong)iVar11 & 0xffffffffffU | 0x3ff0000000000000);
 uVar5 = (uVar5 & 0xe0000) >> 0x11;
 if (uVar5 != 0) {
  iVar6 = uVar5 - 1;
 }
 if (uVar5 != 0) {
  dVar8 = *(double *)(iVar6 * 8 + 0x1182db20);
 }
 fVar16 = (float)dVar4;
 if (uVar5 == 0) {
  dVar8 = 0.0;
 }
 fVar15 = fVar16 * fVar16;
 fVar17 = (fVar16 * 0.19081688 + -0.25059053 + fVar15 * -0.23028938) * fVar15 * fVar15;
 fVar16 = fVar16 * fVar15 * 0.33331645 + fVar17;
 fVar18 = (float)dVar14;
 bVar2 = (uint)ABS(param_1) >> 0x17 == 0;
 bVar3 = 0xfe < (uint)ABS(param_1) >> 0x17;
 if (uVar5 != 0) {
  fVar17 = 4.09291e-41;
 }
 if (bVar3) {
  fVar17 = (float)((uint)fVar17 & 0xffff | 0x42b10000);
 }
 if (bVar3) {
  fVar17 = fVar18 * fVar17;
 }
 if (bVar2) {
  fVar17 = fVar18 * -87.33655;
 }
 uVar5 = -((int)param_1 >> 0x1f);
 if (uVar5 != 0) {
  DAT_1181cca4 = 1.4013e-45;
 }
 uVar12 = (uint)(param_1 == 0.0);
 if (uVar5 == 0) {
  uVar5 = uVar12;
 }
 fVar10 = -3.4028235e+38;
 if (uVar5 != 0) {
  fVar17 = fVar10;
 }
 if (uVar12 != 0) {
  fVar10 = 2.8026e-45;
 }
 if ((!bVar3 && uVar5 == 0) && !bVar2) {
  param_1 = (float)((dVar8 - dVar9 * 0.693147180559945) * dVar14 + dVar4 * dVar14 +
          (double)((fVar16 + fVar15 * -0.5000002) * fVar18));
 }
 if (uVar12 != 0) {
  DAT_1181cca4 = fVar10;
 }
 if ((bVar3 || uVar5 != 0) || bVar2) {
  param_1 = fVar17;
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814FA0-0x118150FC: x = A4, scale = double in B1:B0. This entry sets scale = 1.0 (natural logarithm).
 log2f (0x11814F60, scale 1.4426950408889634) and 0x11814F80 (scale 0.4342944819032518, log10f) do
 the first steps themselves and jump to 0x11814FB4. Dropped block 0x11814FA8 is only the straight path.
 The five listed old-value reads are no error: double instructions read the low word in their first cycle
 and the high word later (ADDDP/SUBDP one cycle later, MPYDP in cycles 3-4), exactly when the high word
 of the earlier result arrives. The C above has the right values there; clean form: */
double r   = RCPDP((double)x);               /* 8-bit hardware estimate of 1/x */
r          = keep_top_3_mantissa_bits(r);    /* CLR bits 0-16 of the high word, low word is 0 */
int    e   = exponent(r);                    /* unbiased */
int    k   = mantissa_top_3_bits(r);         /* 0..7 */
double f   = (double)x * r - 1.0;
double tab = k ? table_1182DB20[k - 1] : 0.0;       /* -ln(1 + k/8) */
float  g   = (float)f;
float  g2  = g * g;
float  p   = g2 * g * 0.33331645f
     + (-0.25059053f + 0.19081688f * g + -0.23028938f * g2) * (g2 * g2)
     + -0.50000018f * g2;
double y   = (tab - e * 0.693147180559945) * scale + f * scale + (double)(p * (float)scale);
/* 0x11815048-0x118150FC: special cases. C above is right here except for the type of the error codes:
 0x1181CCA4 is the integer errno, the "float" values 1.4e-45 and 2.8e-45 are 1 and 2. */
int ex = bits(x) >> 23 & 0xFF;
if (bits(x) >> 31) {                         /* negative, also -0.0 */
  errno = 1;
  return -3.4028235e38f;                   /* not scaled */
}
if (bits(x) == 0) {
  errno = 2;
  return -3.4028235e38f;                   /* not scaled */
}
if (ex == 0)                                 /* denormal */
  return -87.33655f * (float)scale;
if (ex == 255)                               /* +inf, NaN */
  return big * (float)scale;
  /* big should be 88.72284 (0x42B17218), but the low half is loaded under the old value of A1 (= k,
   0x11815088). For +inf r = 0, so k = 0 and the low half keeps bits of an earlier float result:
   big is then 0x42B1xxxx, between 88.5 and 89.0. The exact bits were not worked out. */
return (float)y;

/* @@ 0x11815100 sub_11815100 | 352B | ghidra | callers(7): sub_11806628, sub_11809720, sub_1180B718, sub_1180C208, sub_1180C230 */
float sub_11815100(float param_1,float param_2)
{
 bool bVar1;
 bool bVar2;
 undefined1 *puVar3;
 uint uVar4;
 uint in_A1;
 uint uVar5;
 float fVar6;
 double dVar7;
 float fVar8;
 float fVar9;
 code *UNRECOVERED_JUMPTABLE;
 byte bVar10;
 uint in_B1;
 uint uVar11;
 code *unaff_retaddr;
 ulonglong uVar12;
 float unaff_B10;
 undefined1 auStack_8 [8];
 fVar9 = 0.0;
 uVar5 = in_A1 | 1;
 uVar11 = in_B1 | 1;
 if (param_2 == 0.0) {
  fVar9 = 1.0;
 }
 else {
  uVar5 = (uint)((uint)ABS(param_1) >> 0x17 < 0xfe);
  uVar11 = (uint)(1 < (uint)ABS(param_1) >> 0x17);
 }
 if (uVar5 == 0) {
  fVar9 = INFINITY;
 }
 bVar10 = uVar5 == 0 || param_2 == 0.0;
 if (uVar11 == 0) {
  bVar10 = bVar10 + 1;
 }
 fVar6 = param_1;
 if ((int)param_1 < 0) {
  fVar6 = ABS(param_1);
 }
 bVar2 = 0.0 < param_2 || param_1 == 0.0;
 uVar12 = CONCAT44(0xcca4,(int)param_2) & 0xffffffff00000001 | 0x1181000000000000;
 bVar1 = param_2 != (float)(int)param_2;
 if (-1 < (int)param_1) {
  uVar12 = 0x1181cca400000000;
 }
 if ((int)param_1 < 0 && bVar1) {
  fVar9 = -NAN;
  bVar10 = bVar10 | 1;
 }
 else {
  unaff_retaddr = (code *)((uint)uVar12 | (uint)unaff_retaddr);
 }
 puVar3 = (undefined1 *)register0x0000103c;
 if (bVar10 == 0) {
  unaff_B10 = param_2;
  puVar3 = auStack_8;
 }
 if (bVar10 == 0) {
  *(code **)(puVar3 + 4) = UNRECOVERED_JUMPTABLE;
  UNRECOVERED_JUMPTABLE = unaff_retaddr;
 }
 if (0.0 >= param_2 && param_1 != 0.0) {
  bVar2 = (int)param_1 < 0 && bVar1;
 }
 if (bVar2) {
  *(undefined4 *)(uVar12 >> 0x20) = 1;
 }
 if (bVar10 != 0) {
  return fVar9;
 }
 fVar9 = sub_11814FA0(fVar6);
 fVar9 = fVar9 * unaff_B10;
 bVar1 = fVar9 < -87.33655;
 bVar2 = 88.02969 < fVar9;
 if (bVar1) {
  fVar9 = 0.0;
 }
 if (bVar2) {
  fVar9 = INFINITY;
 }
 if (bVar1 || bVar2) {
  return fVar9;  /* branch to A10, which holds the saved return address (B3) */
 }
 fVar8 = fVar9 * 1.0;
 fVar6 = fVar9 * 23.08312 + 0.5;
 uVar11 = (uint)fVar6;
 bVar1 = (uint)ABS(fVar8) >> 0x17 < 0x72;
 if (bVar1) {
  fVar9 = fVar8 + 1.0;
 }
 uVar5 = (uint)(fVar6 < 0.0);
 if (uVar5 != 0) {
  uVar11 = uVar11 - 1;
 }
 if (bVar1) {
  return fVar9;
 }
 if (fVar8 <= 88.72283) {
  fVar9 = (fVar9 - (float)(int)uVar11 * 0.043319702) - (float)(int)uVar11 * 1.9966365e-06;
  uVar4 = uVar11 & 3;
  if (uVar4 != 0) {
   uVar4 = uVar4 + 3;
  }
  dVar7 = *(double *)(((uVar11 & 0xf) >> 2) * 8 + 0x1182dac0) *
      *(double *)(uVar4 * 8 + 0x1182dac0);
  return (float)((double)CONCAT44(((int)uVar11 >> 4) * 0x100000 + (int)((ulonglong)dVar7 >> 0x20),
                  SUB84(dVar7,0)) *
         ((double)(DAT_1182daf8 * fVar9 * fVar9 * fVar9 + DAT_1182dafc * fVar9 * fVar9 +
             fVar9 * DAT_1182db00) +
         (double)((longlong)(int)uVar5 - (longlong)(int)uVar5 & 0xffffffffffU |
             0x3ff0000000000000)));
 }
 DAT_1181cca4 = 2;
 return 3.4028235e+38;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815100-0x11815254: float powf(float x, float y)
 No loop. 0x11815228 reads the OLD A10 (return address of powf, bit 0 = negate flag), not the word
 loaded at 0x1181521C: this restores B3, then the caller's A10 arrives.
 Wrong above: the sign for negative x with odd y is lost (0x11815240-0x11815254), the "jump table" is
 the plain return, and expf (sub_11814E20) is shown inlined. */
int   expo = (float_bits(x) >> 23) & 0xFF;
int   neg  = float_bits(x) >> 31;
int   yi   = (int)y;                    /* rounded to zero */
int   negate = 0;
int   special = 0;
float result = 0.0f;                    /* value of the special cases */
if (y == 0)    { result = 1.0f; special = 1; }
else {
  if (expo >= 254) { result = INFINITY; special = 1; }    /* |x| >= 2^127, for any sign of y */
  if (expo <= 1)     special = 1;                         /* 0 and very small x: 0.0 */
}
if (neg) {
  if ((float)yi == y) negate = yi & 1;
  else { result = NAN; special = 1; }                     /* bits 0xFFFFFFFF */
}
if ((x is +0.0 && y <= 0) || (neg && (float)yi != y))
  errno = 1;                          /* 0x1181CCA4, EDOM; 0^negative still returns 0.0 */
if (special)
  return result;
float t = y * logf(fabsf(x));           /* sub_11814FA0 */
if (t < -87.33655f) return 0.0f;        /* 0xC2AEAC50 */
if (t >  88.02969f) return INFINITY;    /* 0x42B00F34; also when negate is set */
if (negate)
  return -expf(t);                    /* 0x11815240: sign bit inverted after the call */
return expf(t);                         /* sub_11814E20, jump, returns directly to the caller */

/* @@ 0x11815260 sub_11815260 | 20B | ghidra | callers(0):  */
float sub_11815260(float param_1)
{
 float fVar1;
 uint uVar2;
 float fVar3;
 float fVar4;
 float fVar5;
 uint uVar6;
 fVar1 = ABS(param_1) + 1.5707964;
 uVar2 = (uint)ROUND(ABS(fVar1) * 0.31830987);
 fVar3 = (float)(int)uVar2;
 fVar3 = (ABS(fVar1) - fVar3 * 3.140625) - fVar3 * 0.0009676536;
 fVar4 = fVar3 * fVar3;
 fVar5 = fVar4 * fVar4;
 uVar6 = (uint)fVar1 >> 0x1f;
 if ((uVar2 & 1) != 0) {
  uVar6 = uVar6 ^ 1;
 }
 if (0x72 < (uint)ABS(fVar3) >> 0x17) {
  fVar3 = fVar3 + fVar3 * (fVar5 * (fVar5 * 2.6019031e-06 + 0.0083330255) +
              (fVar5 * -0.00019807418 + -0.16666657) * fVar4);
 }
 if (uVar6 != 0) {
  fVar3 = (float)((uint)fVar3 ^ uVar6 << 0x1f);
 }
 if (0x93 < (uint)ABS(fVar1) >> 0x17) {
  fVar3 = 0.0;
 }
 return fVar3;
}

/* @@ 0x11815274 sub_11815274 | 268B | ghidra | callers(3): sub_11801098, sub_118016EC, sub_11809720 */
float sub_11815274(float param_1)
{
 uint uVar1;
 float fVar2;
 float fVar3;
 float fVar4;
 uint uVar5;
 uVar1 = (uint)ROUND(ABS(param_1) * 0.31830987);
 fVar2 = (float)(int)uVar1;
 fVar2 = (ABS(param_1) - fVar2 * 3.140625) - fVar2 * 0.0009676536;
 fVar3 = fVar2 * fVar2;
 fVar4 = fVar3 * fVar3;
 uVar5 = (uint)param_1 >> 0x1f;
 if ((uVar1 & 1) != 0) {
  uVar5 = uVar5 ^ 1;
 }
 if (0x72 < (uint)ABS(fVar2) >> 0x17) {
  fVar2 = fVar2 + fVar2 * (fVar4 * (fVar4 * 2.6019031e-06 + 0.0083330255) +
              (fVar4 * -0.00019807418 + -0.16666657) * fVar3);
 }
 if (uVar5 != 0) {
  fVar2 = (float)((uint)fVar2 ^ uVar5 << 0x1f);
 }
 if (0x93 < (uint)ABS(param_1) >> 0x17) {
  fVar2 = 0.0;
 }
 return fVar2;
}

/* @@ 0x11815380 sub_11815380 | 256B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 118153d4, 118153e4: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
void sub_11815380(void)
{
 bool bVar1;
 undefined4 *puVar2;
 undefined *puVar3;
 uint uVar4;
 code *pcVar5;
 undefined4 *puVar6;
 if (DAT_1181cca8 != (undefined4 *)0x0) {
  puVar3 = (undefined *)DAT_1181cca8[1];
  pcVar5 = (code *)*DAT_1181cca8;
  puVar6 = &DAT_1181cca8;
  uVar4 = (uint)(puVar3 == &DAT_1181cb00);
  bVar1 = puVar3 == (undefined *)0x0;
  while( true ) {
   puVar2 = DAT_1181cca8;
   if (puVar3 == (undefined *)0x0) {
    uVar4 = 0;
   }
   *puVar6 = pcVar5;
   if (puVar3 == (undefined *)0x0) {
    pcVar5 = (code *)puVar2[2];
   }
   if (bVar1) {
    puVar6 = (undefined4 *)(*pcVar5)(puVar6);
   }
   else if (uVar4 == 0) {
    puVar6 = (undefined4 *)(*(code *)puVar2[2])(puVar3,2);
   }
   else {
    puVar6 = (undefined4 *)(*(code *)puVar2[2])();
   }
   pcVar5 = (code *)&DAT_1181cca8;
   if (DAT_1181cca8 == (undefined4 *)0x0) break;
   puVar3 = (undefined *)DAT_1181cca8[1];
   bVar1 = false;
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815380-0x1181547C: void run_static_dtors(void)
 Record: node[0] = next, node[1] = object, node[2] = destructor. List head at 0x1181CCA8.
 Old value / dropped block 0x11815448: three loads of node[2] (0x118153D0, D4, D8) serve the three call
 paths, one is executed on each path, and each call waits until the load has arrived; the call never uses the
 "next" pointer that A3 held before. 0x11815448-0x11815460 are delay slots of the branch back.
 IDA shows the target of 0x11815442 as 0x118154C4; it is the loop start 0x118153C4.
 Wrong above: one call goes to *node (the next pointer), and "next" is written through the return value
 of the last destructor; A4 is set to the list head again before every pass. */
struct dtor_node { struct dtor_node *next; void *object; void (*dtor)(void *, int); };
struct dtor_node *node;
while ((node = *(struct dtor_node **)0x1181CCA8) != NULL) {
  *(struct dtor_node **)0x1181CCA8 = node->next;      /* unlink before the call */
  if (node->object == NULL || node->object == (void *)0x1181CB00)
    ((void (*)(void))node->dtor)();                 /* plain function, no arguments set */
  else
    node->dtor(node->object, 2);                    /* 2 = delete flags: destroy, do not free */
}

/* @@ 0x11815480 _auto_init | 224B | ghidra | callers(2): _c_int00, sub_11815380 */
/* WARNING: C6000 same-packet hazard at 118154a4, 11815514: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
void _auto_init(size_t *param_1,size_t *param_2)
{
 bool bVar1;
 bool bVar2;
 size_t __n;
 int *piVar3;
 size_t *psVar4;
 uint uVar5;
 size_t *__dest;
 size_t in_A6;
 size_t *psVar6;
 code *in_B0;
 code *pcVar7;
 int *unaff_B10;
 code *pcVar8;
 pcVar8 = (code *)0x0;
 bVar2 = false;
 psVar6 = param_1 + 1;
 if (param_1 == (size_t *)0xffffffff) {
  piVar3 = &__pinit_table;
  bVar2 = false;
 }
 else {
  __n = *param_1;
  if (__n != 0) {
   bVar1 = true;
   __dest = (size_t *)*psVar6;
   psVar4 = param_1;
   do {
    param_2 = psVar4 + 2;
    param_1 = __dest;
    in_A6 = __n;
    if (bVar2) {
     param_1 = memcpy(__dest,param_2,__n);
    }
    if (bVar1) {
     param_1 = memcpy(param_1,param_2,in_A6);
    }
    bVar1 = false;
    psVar4 = (size_t *)((int)psVar6 + __n + 0xb & 0xfffffff8);
    psVar6 = psVar4 + 1;
    __n = *psVar4;
    if (__n != 0) {
     param_1 = (size_t *)*psVar6;
    }
    bVar2 = __n != 0;
    __dest = param_1;
   } while (__n != 0);
  }
  uVar5 = 0xffffdb58;
  if (bVar2) {
   memcpy(param_1,param_2,in_A6);
  }
  piVar3 = (int *)(uVar5 & 0xffff | 0x11820000);
  bVar2 = piVar3 == (int *)0xffffffff;
 }
 if (bVar2) {
  pcVar7 = (code *)0x1;
  piVar3 = unaff_B10;
 }
 else {
  in_B0 = (code *)*piVar3;
  pcVar7 = in_B0;
 }
 bVar1 = pcVar7 == (code *)0x0;
 if ((!bVar2) && (bVar1 = false, pcVar7 != (code *)0x0)) {
  bVar2 = true;
  pcVar7 = pcVar8;
  do {
   if (bVar1) {
    (*pcVar7)();
   }
   if (bVar2) {
    (*in_B0)();
   }
   bVar2 = false;
   piVar3 = piVar3 + 1;
   pcVar7 = (code *)*piVar3;
   bVar1 = pcVar7 != (code *)0x0;
   pcVar8 = (code *)0x0;
  } while (pcVar7 != (code *)0x0);
 }
 if (bVar1) {
  (*pcVar8)();
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815480-0x1181555C: whole function. The listed reads of A0 are no hazard in fact: the load at 0x11815494 runs
 only when cinit != -1 ([!A0]), but then 0x11815508 is reached much later; when cinit == -1 the branch to
 0x11815508 is taken and the load is not executed, A0 is the result of the compare at 0x118154A4. The load
 of A0 at 0x1181550C is read 5 cycles later (0x11815518, 0x11815520); the branch and the MV beside it use
 the old A0 = (table == -1).
 Wrong above: the calls in delay slots appear twice under flags, the arguments of memcpy are mixed up. */
void _auto_init(uint32_t *cinit)
{
  if (cinit != (uint32_t *)-1) {
    /* 0x11815494-0x118154F8: records {uint32 size, uint32 dest, data[size], pad to 8}, size 0 = end */
    while (cinit[0] != 0) {
      uint32_t size = cinit[0];
      memcpy((void *)cinit[1], &cinit[2], size);
      cinit = (uint32_t *)(((uint32_t)&cinit[2] + size + 7) & ~7u);
    }
  }
  void (**table)(void) = (void (**)(void))0x1182DB58;     /* .pinit */
  if (table != (void *)-1)                                /* always true here */
    while (*table != NULL) {
      (*table)();
      table++;
    }
}

/* @@ 0x11815560 sub_11815560 | 156B | ghidra | callers(1): sub_11807338 */
uint sub_11815560(uint param_1,uint param_2,int param_3)
{
 uint in_A0;
 uint uVar1;
 uint uVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 iVar4 = LZCOUNT(param_2);
 if (iVar4 == 0) {
  iVar4 = param_2 << 1;
 }
 iVar5 = -((int)param_2 >> 0x1f);
 uVar2 = (uint)(-param_2 == (param_2 & -param_2));
 uVar1 = param_1;
 if ((int)param_1 < 0) {
  uVar1 = -param_1;
 }
 iVar3 = iVar4;
 if (iVar5 != 0) {
  param_2 = -param_2;
 }
 while( true ) {
  if (iVar3 != 0) {
   if (uVar1 < param_2) {
    uVar1 = uVar1 << 1;
   }
   else {
    uVar1 = (uVar1 - param_2) * 2 + 1;
   }
  }
  if (iVar3 != 0) {
   iVar3 = iVar3 + -1;
  }
  if (iVar5 == 0) break;
  iVar5 = iVar5 + -1;
 }
 if (-1 < (int)param_1) {
  uVar1 = uVar1 << (in_A0 & 0x3f);
 }
 if ((int)param_1 < 0) {
  uVar1 = 0;
 }
 if (-1 < (int)param_1) {
  uVar1 = uVar1 >> (in_A0 & 0x3f);
 }
 if (param_3 != iVar4) {
  uVar1 = -uVar1;
 }
 if (param_1 != 0x80000000) {
  uVar2 = 0;
 }
 if (uVar2 != 0) {
  uVar1 = uVar1 + uVar2;
 }
 return uVar1;
}

/* @@ 0x118155FC sub_118155FC | 68B | ghidra | callers(0):  */
uint sub_118155FC(int param_1,undefined4 param_2,int param_3)
{
 uint in_A0;
 int in_A1;
 uint uVar1;
 int unaff_A10;
 int unaff_A11;
 int in_B5;
 if (in_A1 == 0) {
  uVar1 = (uint)(param_1 << (in_A0 & 0x3f)) >> (in_A0 & 0x3f);
 }
 else {
  uVar1 = 0;
 }
 if (param_3 != in_B5) {
  uVar1 = -uVar1;
 }
 if (unaff_A11 != -0x80000000) {
  unaff_A10 = 0;
 }
 if (unaff_A10 != 0) {
  uVar1 = uVar1 + unaff_A10;
 }
 return uVar1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x118155FC-0x11815630: C above is right here. The two loads (0x11815600 A11, 0x11815614 A10) only restore the
 caller's registers from the stack; their results arrive after the last use. CMPEQ at 0x11815620 and MV at
 0x1181562C therefore use the old values, which divi (0x11815560) computed, as the C shows. */
/* On entry, from divi: A4 = result of the SUBC steps, A0 = number of bits above the quotient,
 A1 = 1 if |dividend| < |divisor|, A6 / B5 = sign bits of dividend / divisor, A11 = dividend,
 A10 = correction (-1, 0 or +1) for the dividend 0x80000000. */
uint32_t q = (A1 == 0) ? (((uint32_t)A4 << A0) >> A0) : 0;
if (A6 != B5)
  q = -q;
if (A11 == (int32_t)0x80000000)
  q += A10;
return (int32_t)q;

/* @@ 0x11815640 exit | 224B | ghidra | callers(1): _c_int00 */
void exit(int __status)
{
 (*(code *)PTR_sub_11815FA0_1181cc94)();
 if ((DAT_1181cc8c != (code *)0x0) && (DAT_1181cc8c != (code *)0x0)) {
  (*DAT_1181cc8c)(__status);
 }
 if ((DAT_1181cc88 != (code *)0x0) && (DAT_1181cc88 != (code *)0x0)) {
  (*DAT_1181cc88)();
 }
 (*(code *)PTR_sub_11815FA0_1181cc98)();
 sub_11815FC0();
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815640-0x1181568C: C above is right here. Dropped block 0x11815684 is the return address setup of
 a call "if (hook != 0 && hook != -1)" whose second test compares the constant -1 with itself (a weak
 symbol that was not linked), so the call can never happen. */
/* 0x11815688-0x11815704: C above is right here. The calls go through B3 set in the delay slots:
 (*0x1181CC94)()   = 0x11815FA0, empty lock hook
 if (*0x1181CC8C) (*0x1181CC8C)(status)      exit handlers, 0 at start
 if (*0x1181CC88) (*0x1181CC88)()            0 at start
 (*0x1181CC98)()   = 0x11815FA0, empty unlock hook
 abort()           = 0x11815FC0, then an endless loop. */

/* @@ 0x11815720 sub_11815720 | 224B | ghidra | callers(3): dsp_init, sub_11812F24, sub_11815F60 */
uint * sub_11815720(uint *param_1,byte param_2,uint param_3)
{
 byte *pbVar1;
 bool bVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint *puVar7;
 uint *puVar8;
 uVar3 = -(int)param_1;
 uVar4 = uVar3 & 7;
 uVar6 = (uint)param_2 << 0x18 | (uint)param_2 << 0x10 | (uint)param_2 << 8 | (uint)param_2;
 bVar2 = uVar4 < param_3;
 if (bVar2) {
  uVar5 = uVar3 & 2;
  param_3 = param_3 - uVar4;
 }
 else {
  uVar5 = 0;
 }
 uVar4 = uVar3 & 1;
 if (bVar2) {
  uVar3 = uVar3 & 4;
 }
 else {
  uVar3 = 0;
  uVar4 = 0;
 }
 puVar7 = param_1;
 if (uVar4 != 0) {
  puVar7 = (uint *)((int)param_1 + 1);
  *(byte *)param_1 = param_2;
 }
 uVar4 = param_3;
 if (param_3 == 0) {
  uVar4 = 0;
 }
 if (uVar5 != 0) {
  *(short *)puVar7 = (short)uVar6;
  puVar7 = (uint *)((int)puVar7 + 2);
 }
 if (uVar3 != 0) {
  *puVar7 = uVar6;
  puVar7 = puVar7 + 1;
 }
 puVar8 = puVar7;
 if (0xf < param_3) {
  c6000_sploop(1,0);
  puVar8 = puVar7 + 4;
  *(ulonglong *)puVar7 = CONCAT44(uVar6,uVar6);
  *(ulonglong *)(puVar7 + 2) = CONCAT44(uVar6,uVar6);
  c6000_spkernel(0x20);
 }
 puVar7 = puVar8;
 if ((uVar4 & 8) != 0) {
  puVar7 = puVar8 + 2;
  *(ulonglong *)puVar8 = CONCAT44(uVar6,uVar6);
 }
 puVar8 = puVar7;
 if ((uVar4 & 4) != 0) {
  puVar8 = puVar7 + 1;
  *puVar7 = uVar6;
 }
 if ((uVar4 & 2) != 0) {
  *(byte *)puVar8 = param_2;
 }
 pbVar1 = (byte *)((int)puVar8 + 1);
 if ((uVar4 & 2) != 0) {
  puVar8 = (uint *)((int)puVar8 + 2);
  *pbVar1 = param_2;
 }
 if ((uVar4 & 1) != 0) {
  *(byte *)puVar8 = param_2;
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815720-0x1181579C: C above is right here: pattern, up to 7 single stores until dst is aligned to 8 (only if
 len is larger than that head). The conditional stores read A0 before it is overwritten. */
uint8_t *p = dst;
uint32_t v4 = 0x01010101u * (uint8_t)value;
uint32_t head = -(uint32_t)dst & 7;
uint32_t rest = len;
if (len > head) {
  if (head & 1) { *p = (uint8_t)value;         p += 1; }
  if (head & 2) { *(uint16_t *)p = (uint16_t)v4; p += 2; }
  if (head & 4) { *(uint32_t *)p = v4;         p += 4; }
  rest = len - head;
}
/* 0x118157A0-0x118157AC: SPLOOP ii = 1, ILC = rest >> 4, so rest / 16 passes of 16 bytes.
 Registers: B6 = p (first doubleword), A3 = p + 8 (second), B5:B4 = A5:A4 = pattern.
 After it: A9 = B6 = p after the block, B7 = rest & 15.
 Wrong above: only one pass of 16 bytes is shown. */
for (i = 0; i < rest >> 4; i++) {               /* skipped if rest < 16 */
  ((uint32_t *)p)[0] = v4;
  ((uint32_t *)p)[1] = v4;
  ((uint32_t *)p)[2] = v4;
  ((uint32_t *)p)[3] = v4;
  p += 16;
}
/* 0x118157B4-0x118157EC: C above is right here: the last 0-15 bytes, stores without alignment, in the
 delay slots of the return. */
if (rest & 8) { store_u32(p, v4); store_u32(p + 4, v4); p += 8; }
if (rest & 4) { store_u32(p, v4); p += 4; }
if (rest & 2) { p[0] = (uint8_t)value; p[1] = (uint8_t)value; p += 2; }
if (rest & 1) p[0] = (uint8_t)value;
return dst;

/* @@ 0x11815800 sub_11815800 | 120B | ghidra | callers(1): sub_1180F498 */
uint sub_11815800(uint param_1,uint param_2,int param_3)
{
 int iVar1;
 uint uVar2;
 int in_B0;
 int iVar3;
 uint in_B2;
 iVar1 = -((int)param_1 >> 0x1f);
 iVar3 = -((int)param_2 >> 0x1f);
 uVar2 = param_1;
 if (iVar1 != 0) {
  uVar2 = -param_1;
 }
 if (iVar3 != 0) {
  param_2 = -param_2;
 }
 while( true ) {
  if (in_B0 != 0) {
   if (uVar2 < param_2) {
    uVar2 = uVar2 << 1;
   }
   else {
    uVar2 = (uVar2 - param_2) * 2 + 1;
   }
  }
  if (in_B0 != 0) {
   in_B0 = in_B0 + -1;
  }
  if (iVar3 == 0) break;
  iVar3 = iVar3 + -1;
 }
 if (iVar1 == 0) {
  param_1 = uVar2 >> (in_B2 & 0x3f);
  iVar1 = param_3;
 }
 if (iVar1 != 0) {
  param_1 = -param_1;
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815800-0x11815874 and the dropped block 0x11815878-0x118158B8: int32_t remi(int32_t num, int32_t den)
 A4 = num, B4 = den. Shift-and-subtract remainder with the SUBC instruction.
 Loop 0x11815868: one cycle long. Five branches are already on their way when it is entered, so it
 runs max(k, 6) times; SUBC works only while B0 (= k) counts down, so k steps are real. One more SUBC is
 done before the loop at 0x1181585C: k + 1 steps in total.
 Wrong above: the loop has no visible start values (B0, B2 and the shifted divisor are missing) and
 the test uses the wrong counter. The end is the separate function sub_11815878. */
uint32_t abs_num = num < 0 ? -(uint32_t)num : num;
uint32_t abs_den = den < 0 ? -(uint32_t)den : den;
int32_t r;
if (abs_num < abs_den) {                    /* A1; the loop runs too, its result is not used */
  r = num;
} else {
  int k = NORM(abs_den) - NORM(abs_num);  /* NORM = number of redundant sign bits; 0..30 for den != 0 */
  uint32_t d = abs_den << k;
  uint32_t acc = abs_num;
  for (int i = 0; i < k + 1; i++)
    acc = (acc >= d) ? ((acc - d) << 1) + 1 : acc << 1;
  r = (int32_t)(acc >> (k + 1));          /* upper bits = remainder, lower k + 1 bits = quotient */
  if (num < 0)
    r = -r;                             /* sign of the dividend */
}
/* 0x11815888-0x118158B8: |INT32_MIN| does not fit the scheme when den is a power of two.
 A10 (num == 0x80000000) is read at 0x118158B4 before the caller's A10 comes back from the stack. */
uint32_t low_bit = (uint32_t)den & -(uint32_t)den;
if (num == INT32_MIN && ((uint32_t)den == low_bit || -(uint32_t)den == low_bit))
  r = 0;
return r;

