/* @@ 0xFFF08C88 sub_FFF08C88 | 232B | ghidra | callers(3): sub_FFF09993, sub_FFF0A7F9, sub_FFF0B55D */
uint sub_FFF08C88(ushort *param_1)
{
 int iVar1;
 uint uVar2;
 bool bVar3;
 uint uVar4;
 iVar1 = sub_FFF1AAD3((byte *)param_1,2);
 uVar4 = 0xffff;
 if (((((iVar1 != 0) && (uVar2 = sub_FFF1A96B(param_1), 0 < (int)uVar2)) && (uVar2 < 0xde)) &&
   ((((((uVar2 = uVar2 - 1 & 0xffff, (DAT_0000af1c & 1) != 0 ||
     ((&DAT_fff88283)[uVar2 * 4] != '\x01')) ||
     (*(short *)(&DAT_fff88284 + uVar2 * 4) != 0x11)) &&
    (((DAT_0000e9df != '\0' || ((&DAT_fff88283)[uVar2 * 4] != '\0')) ||
     ((&DAT_fff87286)[(uint)*(ushort *)(&DAT_fff88284 + uVar2 * 4) * 0x20] != '\x01')))) &&
    (((DAT_0000e9df != '\0' || ((&DAT_fff88283)[uVar2 * 4] == '\0')) ||
    ((&DAT_fff81d23)[(uint)*(ushort *)(&DAT_fff88284 + uVar2 * 4) * 0x20] != '\x01')))) &&
   (((bVar3 = sub_FFF29B8A(), bVar3 || ((&DAT_fff88283)[uVar2 * 4] != '\x01')) ||
    (*(short *)(&DAT_fff88284 + uVar2 * 4) != 0x100)))))) &&
  (((iVar1 = sub_FFF29BAE(), iVar1 != 0 || ((&DAT_fff88283)[uVar2 * 4] != '\x01')) ||
   (*(short *)(&DAT_fff88284 + uVar2 * 4) != 9)))) {
  uVar4 = uVar2;
 }
 return uVar4;
}

/* @@ 0xFFF08D70 sub_FFF08D70 | 102B | ghidra | callers(1): sub_FFF09993 */
undefined4 sub_FFF08D70(char param_1,char param_2,uint param_3)
{
 int iVar1;
 undefined4 uVar2;
 byte bVar3;
 ushort auStack_14 [2];
 char local_10;
 byte local_f;
 iVar1 = (param_3 & 0xffff) * 0x20;
 bVar3 = param_2 - 2;
 uVar2 = 1;
 if (param_1 == '\0') {
  if (1 < bVar3) {
   return 1;
  }
 }
 else {
  if (param_1 != '\x01') {
   return 1;
  }
  if (2 < bVar3) {
   return 1;
  }
 }
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c8,bVar3);
 sub_FFF073EA(auStack_14);
 if (((local_10 == '\0') && ((byte)(&DAT_fff8728c)[iVar1] <= local_f)) &&
  (local_f <= (byte)(&DAT_fff87290)[iVar1])) {
  *(&PTR_DAT_fff87280)[(param_3 & 0xffff) * 8] = local_f;
  sub_FFF3D0C2(param_3 & 0xff);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF08DD6 sub_FFF08DD6 | 839B | ghidra | callers(1): sub_FFF09993 */
char sub_FFF08DD6(char param_1,int param_2,uint param_3)
{
 byte bVar1;
 char cVar9;
 uint uVar2;
 uint uVar3;
 int iVar4;
 undefined1 *puVar5;
 undefined *puVar6;
 undefined *puVar7;
 undefined *puVar8;
 undefined1 *puVar10;
 short sVar11;
 int iVar12;
 uint uVar13;
 undefined4 *puVar14;
 byte bVar15;
 bool bVar16;
 byte abStack_54 [3];
 undefined1 uStack_51;
 undefined1 local_50;
 ushort local_4c;
 undefined1 uStack_49;
 undefined1 local_48;
 undefined1 local_47;
 undefined1 local_46;
 undefined1 local_45;
 char local_44;
 byte local_43;
 undefined1 local_40;
 undefined1 local_3f;
 undefined1 local_3e;
 undefined1 local_3d;
 undefined1 local_3c;
 undefined1 local_3b;
 undefined1 local_3a;
 undefined1 local_39;
 undefined1 local_38;
 undefined1 local_37;
 undefined1 local_36;
 undefined1 local_35;
 byte local_34;
 undefined1 local_33;
 undefined1 local_32;
 undefined1 local_31;
 undefined *local_30;
 char local_2c;
 char *local_28;
 uint local_24;
 iVar12 = (param_3 & 0xffff) * 0x24;
 puVar14 = (undefined4 *)(&DAT_fff85b58 + iVar12);
 local_2c = '\x01';
 uVar2 = param_2 - 2U & 0xff;
 if (param_1 == '\x04') {
  if ((((uVar2 < 5) && (DAT_0000bf33 == '\0')) && (cVar9 = sub_FFF435AA(), cVar9 == '\0')) &&
   ((DAT_0000d3be & 0x80) == 0)) {
   sub_FFF3E934();
   sub_FFF3EA12();
   sub_FFF1AA0A((int)abStack_54,DAT_0000d5cb,5);
   sub_FFF1ABEE(&uStack_51,&DAT_000089c8,uVar2);
   local_50 = 0;
   iVar12 = sub_FFF1AAD3(abStack_54,5);
   if (iVar12 != 0) {
    uVar2 = sub_FFF1A9AD(abStack_54);
    uVar3 = sub_FFF3F409('\0');
    if (uVar2 <= uVar3) {
     DAT_0000d5cb = uVar2;
     sub_FFF2D01A(2);
     local_2c = '\0';
     goto LAB_fff090fe;
    }
   }
  }
 }
 else if (param_1 == '\x05') {
  if (uVar2 < 5) {
   uVar3 = (uint)*(short *)*puVar14;
   uVar13 = uVar3;
   if ((int)uVar3 < 0) {
    uVar13 = -uVar3;
   }
   sub_FFF1AA0A((int)&local_4c,(uVar13 & 0xffff) * 10,4);
   if ((int)uVar3 < 0) {
    local_4c._0_1_ = 1;
   }
   sub_FFF1ABEE(&uStack_49,&DAT_000089c8,uVar2);
   iVar12 = sub_FFF1AAD3((byte *)&local_4c,4);
   bVar15 = local_4c._0_1_;
   if ((iVar12 != 0) && (local_4c._0_1_ < 2)) {
    local_4c._0_1_ = 0;
    uVar2 = sub_FFF1A995(&local_4c);
    if (uVar2 < 0x18697) {
     sVar11 = (short)(uVar2 / 10);
     if (bVar15 != 0) {
      sVar11 = -sVar11;
     }
     *(short *)*puVar14 = sVar11;
     goto LAB_fff08f47;
    }
   }
  }
 }
 else if (param_1 == '\a') {
  if ((uVar2 <= (byte)(&DAT_fff85b5c)[iVar12]) &&
   (iVar4 = sub_FFF1AAED(-0x67f2f,&DAT_000089c8,uVar2), iVar4 != 0)) {
   puVar5 = &DAT_000089c8 + uVar2;
   for (iVar4 = (byte)(&DAT_fff85b5c)[iVar12] - uVar2; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar5 = 0x20;
    puVar5 = puVar5 + 1;
   }
   if ((param_3 & 0xffff) == 0xe) {
    puVar5 = &DAT_0000c35b;
    puVar10 = &DAT_000089c8;
    for (iVar12 = 0x14; iVar12 != 0; iVar12 = iVar12 + -1) {
     *puVar5 = *puVar10;
     puVar5 = puVar5 + 1;
     puVar10 = puVar10 + 1;
    }
   }
   else {
    puVar5 = (undefined1 *)*puVar14;
    puVar10 = &DAT_000089c8;
    for (uVar2 = (uint)(byte)(&DAT_fff85b5c)[iVar12]; uVar2 != 0; uVar2 = uVar2 - 1) {
     *puVar5 = *puVar10;
     puVar5 = puVar5 + 1;
     puVar10 = puVar10 + 1;
    }
   }
LAB_fff08f47:
   local_2c = '\0';
   goto LAB_fff090fe;
  }
 }
 else if ((((param_1 == '\r') && (uVar2 == 0xf)) &&
     (iVar12 = sub_FFF1AAD3(&DAT_000089c8,4), iVar12 != 0)) &&
     (iVar12 = sub_FFF1AAD3(&DAT_000089cd,5), iVar12 != 0)) {
  local_28 = &DAT_000089d3;
  iVar12 = sub_FFF1AAD3(&DAT_000089d3,4);
  if ((iVar12 != 0) || (iVar12 = sub_FFF7B5FB(local_28,(char *)&DAT_fff98165,4), iVar12 == 0)) {
   uVar2 = sub_FFF1A958((uint)DAT_000089c8);
   bVar15 = 0;
   local_48 = 0;
   local_47 = DAT_000089c9;
   local_46 = DAT_000089ca;
   local_45 = DAT_000089cb;
   puVar6 = (undefined *)sub_FFF1A995((ushort *)&local_48);
   bVar16 = puVar6 == (undefined *)(((uint)puVar6 / 10) * 10);
   if (bVar16) {
    puVar6 = (undefined *)((uint)puVar6 / 10);
   }
   bVar16 = puVar6 <= &DAT_0000ea5f && (bVar16 && (int)uVar2 < 0x5b);
   if ((uVar2 == 0x5a) && (puVar6 != (undefined *)0x0)) {
    bVar16 = false;
   }
   local_24 = (uint)DAT_000089cc;
   if (1 < local_24) {
    bVar16 = false;
   }
   sub_FFF073EA((ushort *)&DAT_000089cd);
   if ((local_44 == '\x01') || (bVar15 = local_43, 0xb4 < local_43)) {
    bVar16 = false;
   }
   local_40 = 0;
   local_3f = DAT_000089cf;
   local_3e = DAT_000089d0;
   local_3d = DAT_000089d1;
   puVar7 = (undefined *)sub_FFF1A995((ushort *)&local_40);
   bVar1 = DAT_000089d2;
   if (puVar7 == (undefined *)(((uint)puVar7 / 10) * 10)) {
    puVar7 = (undefined *)((uint)puVar7 / 10);
   }
   else {
    bVar16 = false;
   }
   if ((&DAT_0000ea60 <= puVar7) ||
    (((bVar16 && (bVar15 == 0xb4)) && (puVar7 != (undefined *)0x0)))) {
    bVar16 = false;
   }
   if (1 < DAT_000089d2) {
    bVar16 = false;
   }
   iVar12 = sub_FFF7B5FB(local_28,(char *)&DAT_fff98165,4);
   if (iVar12 == 0) {
    puVar8 = (undefined *)0x7fffffff;
LAB_fff090a0:
    if (bVar16) {
     local_38 = (undefined1)uVar2;
     local_37 = (undefined1)((uint)puVar6 >> 8);
     local_36 = SUB41(puVar6,0);
     local_35 = 0x4e;
     if (local_24 == 0) {
      local_35 = 0x53;
     }
     local_33 = (undefined1)((uint)puVar7 >> 8);
     local_32 = SUB41(puVar7,0);
     local_31 = 0x45;
     if (bVar1 == 0) {
      local_31 = 0x57;
     }
     local_34 = bVar15;
     local_30 = puVar8;
     sub_FFF2C70E(&local_38);
     iVar12 = sub_FFF3C35B(0xab);
     local_2c = '\0';
     if (iVar12 == 0) goto LAB_fff090fe;
     sub_FFF1104E();
     sub_FFF3C300(0xaa);
    }
   }
   else if (DAT_000089d6 < 2) {
    local_3c = DAT_000089d3;
    local_3b = DAT_000089d4;
    local_3a = DAT_000089d5;
    local_39 = 0;
    uVar3 = sub_FFF1A995((ushort *)&local_3c);
    if (uVar3 / 100 < 0x186a1) {
     puVar8 = sub_FFF4A8A1(uVar3 / 100);
     if ((DAT_000089d6 != 0) && (DAT_000089d6 == 1)) {
      puVar8 = (undefined *)-(int)puVar8;
     }
     goto LAB_fff090a0;
    }
   }
  }
 }
 if (local_2c != '\0') {
  return local_2c;
 }
LAB_fff090fe:
 sub_FFF2D01A((byte)param_3);
 iVar12 = sub_FFF2DF58((byte)param_3);
 if (iVar12 != 0) {
  sub_FFF1104E();
  sub_FFF3BF6F();
 }
 return local_2c;
}

/* @@ 0xFFF0911D sub_FFF0911D | 2166B | ghidra | callers(1): sub_FFF09993 */
char sub_FFF0911D(uint param_1,int3 param_2,ushort param_3)
{
 ushort uVar1;
 bool bVar6;
 char cVar7;
 int iVar2;
 uint uVar3;
 uint uVar4;
 byte *pbVar5;
 byte *pbVar8;
 uint uVar9;
 short sVar10;
 undefined *puVar11;
 byte bVar12;
 int iVar13;
 undefined **ppuVar14;
 byte bVar15;
 ushort auStack_5c [2];
 char local_58;
 byte local_57;
 ushort auStack_54 [2];
 byte local_50 [4];
 undefined1 local_4c;
 byte local_4b;
 undefined1 local_4a;
 undefined1 local_49;
 undefined1 local_48;
 byte local_47;
 undefined1 local_46;
 undefined1 auStack_40 [4];
 undefined1 local_3c;
 undefined1 local_3b;
 undefined1 local_3a;
 uint local_38;
 byte local_34;
 int3 iStack_33;
 ushort local_30;
 ushort uStack_2e;
 undefined **local_2c;
 char local_28;
 undefined1 *local_24;
 undefined **local_20;
 byte local_1c;
 byte local_18;
 uVar9 = (uint)param_3;
 iVar13 = uVar9 * 0x20;
 ppuVar14 = &PTR_DAT_fff81d1c + uVar9 * 8;
 uVar3 = (int)param_2 - 2U & 0xff;
 uVar4 = param_1 & 0xff;
 local_28 = '\x01';
 local_24 = &DAT_000089c8;
 local_34 = (byte)((int)param_2 - 2U);
 local_38 = param_1;
 local_2c = ppuVar14;
 iStack_33 = param_2;
 uStack_2e = param_3;
 local_30 = param_3;
 if (uVar4 == 0) {
  if ((((uVar3 < 2) &&
    (((DAT_0000c3ed != '\x01' && (DAT_0000c3ee != '\x01')) ||
     ((uVar9 != 0xc0 && (uVar9 != 0xc1)))))) &&
    ((DAT_0000c430 != '\x01' ||
    ((((uVar9 != 0xdb && (uVar9 != 0xd7)) && (uVar9 != 0xd8)) && (uVar9 != 0xd9)))))) &&
   ((bVar6 = sub_FFF29B8A(), bVar6 || (uVar9 != 0x100)))) goto LAB_fff091dc;
 }
 else if (uVar4 == 1) {
LAB_fff091dc:
  if (local_34 < 3) {
   sub_FFF0735C((undefined1 *)auStack_5c,&DAT_000089c8,local_34);
   sub_FFF073EA(auStack_5c);
   if (((((local_58 == '\0') && (((DAT_0000e9df != '\0' || (uVar9 != 0x65)) || (local_57 != 2))))
     && (((cVar7 = sub_FFF1D6DD(), cVar7 != '\x05' || ((DAT_0000d5a8 & 0x80) == 0)) ||
       (((uVar9 != 0x8e || (local_57 == DAT_0000c345)) &&
        ((uVar9 != 0x8d || (local_57 == DAT_0000c344)))))))) &&
     ((cVar7 = sub_FFF2C8C0(), cVar7 < '\x04' ||
     (((((((local_57 != 1 || (uVar9 != 0x92)) &&
        ((local_57 != 1 || ((DAT_0000c355 != '\0' || (uVar9 != 0x9e)))))) &&
       ((local_57 != 1 || ((DAT_0000c356 != '\0' || (uVar9 != 0x9f)))))) &&
       ((local_57 != 1 || ((DAT_0000c357 != '\0' || (uVar9 != 0xa0)))))) &&
      ((local_57 != 1 || ((DAT_0000c358 != '\0' || (uVar9 != 0xa1)))))) &&
      (((local_57 != 1 || ((DAT_0000c359 != '\0' || (uVar9 != 0xa2)))) &&
      ((local_57 != 1 || ((DAT_0000c35a != '\0' || (uVar9 != 0xa3)))))))))))) &&
    ((cVar7 = sub_FFF2C8C0(), cVar7 != '\x01' ||
     ((((((((local_57 != 0 || (DAT_0000c355 != '\x01')) || (uVar9 != 0x9e)) &&
       (((local_57 != 0 || (DAT_0000c356 != '\x01')) || (uVar9 != 0x9f)))) &&
       (((local_57 != 0 || (DAT_0000c357 != '\x01')) || (uVar9 != 0xa0)))) &&
      (((local_57 != 0 || (DAT_0000c358 != '\x01')) || (uVar9 != 0xa1)))) &&
      (((local_57 != 0 || (DAT_0000c359 != '\x01')) || (uVar9 != 0xa2)))) &&
     (((local_57 != 0 || (DAT_0000c35a != '\x01')) || (uVar9 != 0xa3)))))))) {
    bVar12 = (&DAT_fff81d2c)[iVar13];
    if (((DAT_0000e9df == '\0') && (uVar9 == 100)) ||
     ((uVar9 == 0x101 && (DAT_0000c336 == '\0')))) {
     bVar12 = 1;
    }
    if (((byte)(&DAT_fff81d28)[iVar13] <= local_57) && (local_57 <= bVar12)) {
     bVar12 = **ppuVar14;
     bVar15 = local_57;
     if ((uVar9 == 0x101) &&
      (((DAT_0000c336 == '\0' && (DAT_0000c410 == '\x02')) && (local_57 == 1)))) {
      bVar15 = 2;
     }
     **ppuVar14 = bVar15;
     local_28 = '\0';
     if (uVar9 == 0xda) {
      if ((bVar15 == 1) && (iVar13 = sub_FFF3C334(0x6a), iVar13 != 0)) {
       sub_FFF1104E();
       sub_FFF3C300(0x6a);
      }
     }
     else if ((uVar9 == 0xbe) || (uVar9 == 0xbf)) {
      if ((bVar15 == 1) && (iVar13 = sub_FFF3C334(0x3f), iVar13 != 0)) {
       sub_FFF1104E();
       sub_FFF3C300(0x3f);
      }
     }
     else if (uVar9 == 0x91) {
      if ((bVar12 != bVar15) &&
       (((DAT_0000c0d9 == 0x26 && (DAT_0000341e == 0x91)) ||
        ((iVar13 = sub_FFF3C35B(0x5d), iVar13 != 0 ||
        (iVar13 = sub_FFF3C35B(0x5e), iVar13 != 0)))))) {
       sub_FFF1104E();
       sub_FFF3C300(0x58);
      }
     }
     else if (uVar9 == 0xa7) {
      iVar13 = sub_FFF3C35B(0x6d);
      if (iVar13 != 0) {
       sub_FFF1104E();
       sub_FFF3C300(0x6d);
       sub_FFF2B87B((ushort)DAT_0000c3aa);
       sub_FFF3BAA5();
      }
     }
     else if (uVar9 == 0x96) {
      if ((bVar12 != bVar15) &&
       (((((DAT_0000c0d9 == 0xb4 || (DAT_0000c0d9 == 0xb5)) || (DAT_0000c0d9 == 0xb8)) ||
        ((DAT_0000c0d9 == 0xb9 || (DAT_0000c0d9 == 200)))) || (DAT_0000c0d9 == 0xc9)))) {
       sub_FFF1104E();
       sub_FFF3BF6F();
      }
     }
     else if (uVar9 == 0x97) {
      if ((bVar12 != bVar15) && (DAT_0000c0d9 == 0xca)) {
       sub_FFF1104E();
       sub_FFF3BF6F();
      }
     }
     else if (uVar9 == 0x79) {
      if (((bVar12 != bVar15) && (DAT_0000c336 == '\x01')) && (DAT_0000c0d9 == 0x5a)) {
       sub_FFF316AD();
      }
     }
     else if (uVar9 == 0x7a) {
      if (((DAT_0000c0d9 == 0x26) && (DAT_0000341e == 0x79)) && (bVar15 == 0)) {
       sub_FFF1104E();
       sub_FFF3BF6F();
      }
      else {
       bVar6 = sub_FFF3BE02((uint)DAT_0000c0d9);
       if ((bVar6) && (bVar12 != bVar15)) {
        sub_FFF1104E();
        sub_FFF3BF6F();
       }
       else if ((DAT_0000c0d9 == 0x5f) && (bVar12 != bVar15)) {
        sub_FFF2B8AD('\0');
       }
       else if (((DAT_0000c0d9 == 0x7b) || (DAT_0000c0d9 == 0x7e)) && (bVar12 != bVar15)) {
        sub_FFF55069();
       }
       else if (((DAT_0000c0d9 == 0x5a) && (bVar12 != bVar15)) && (DAT_0000c335 != '\0')) {
        sub_FFF316AD();
       }
      }
     }
     else if ((uVar9 == 5) &&
         (((1 < bVar12 && (bVar15 < 2)) || ((bVar12 < 2 && (1 < bVar15)))))) {
      if (DAT_0000c0d9 == 0x41) {
       sub_FFF2B8AD('\0');
      }
      else if ((bVar15 < 2) && (iVar13 = sub_FFF3C35B(0x6c), iVar13 != 0)) {
       sub_FFF1104E();
       sub_FFF3C300(0x41);
      }
     }
    }
   }
  }
 }
 else if (uVar4 == 2) {
  if (uVar3 < 3) {
   sub_FFF0735C((undefined1 *)auStack_54,&DAT_000089c8,local_34);
   iVar2 = sub_FFF1AAD3((byte *)auStack_54,2);
   if (((iVar2 != 0) &&
     (iVar2 = sub_FFF1A96B(auStack_54), (int)(uint)*(ushort *)(&DAT_fff81d28 + iVar13) <= iVar2
     )) && (iVar2 <= (int)(uint)*(ushort *)(&DAT_fff81d2c + iVar13))) {
    local_28 = '\0';
    *(short *)*ppuVar14 = (short)iVar2;
   }
  }
 }
 else if (uVar4 == 3) {
  if (((uVar3 == 3) && (iVar2 = sub_FFF1AAD3(&DAT_000089c8,3), iVar2 != 0)) &&
   ((DAT_000089c8 < 0x15 && ((DAT_000089c9 < 0x5a && (DAT_000089ca < 2)))))) {
   uVar3 = sub_FFF1A958((uint)DAT_000089c8);
   uVar4 = sub_FFF1A958((uint)DAT_000089c9);
   sVar10 = (short)uVar3 * 0x3c + (short)uVar4;
   if (DAT_000089ca != 0) {
    sVar10 = -sVar10;
   }
   if ((*(short *)(&DAT_fff81d28 + iVar13) * 5 <= (int)sVar10) &&
    ((int)sVar10 <= *(short *)(&DAT_fff81d2c + iVar13) * 5)) {
    local_28 = '\0';
    *(short *)*ppuVar14 = sVar10 / 5;
   }
  }
 }
 else if (uVar4 == 6) {
  if (uVar3 == 1) {
   iVar2 = (uVar9 + 1) * 0x20;
   uVar3 = (int)(uint)DAT_000089c8 >> 4;
   uVar4 = DAT_000089c8 & 0xf;
   if (((((byte)(&DAT_fff81d28)[iVar13] <= uVar4) && (uVar4 <= (byte)(&DAT_fff81d2c)[iVar13])) &&
     ((byte)(&DAT_fff81d28)[iVar2] <= uVar3)) && (uVar3 <= (byte)(&DAT_fff81d2c)[iVar2])) {
    local_28 = '\0';
    **ppuVar14 = (char)uVar4;
    *(&PTR_DAT_fff81d1c)[(uVar9 + 1) * 8] = (char)uVar3;
   }
  }
 }
 else if (uVar4 == 8) {
  if ((uVar3 == 2) && (iVar2 = sub_FFF1AAD3(&DAT_000089c8,2), iVar2 != 0)) {
   uVar3 = sub_FFF1A958((uint)DAT_000089c8);
   local_1c = (byte)uVar3;
   local_20 = &PTR_DAT_fff81d1c + (uVar9 + 1) * 8;
   uVar4 = sub_FFF1A958((uint)DAT_000089c9);
   local_18 = (byte)uVar4;
   if (((((int)(uint)(byte)(&DAT_fff81d28)[iVar13] <= (int)uVar3) &&
     ((local_1c <= *(byte *)(local_2c + 4) && (*(byte *)(local_20 + 3) <= local_18)))) &&
     (local_18 <= *(byte *)(local_20 + 4))) && (local_1c < local_18)) {
    **local_2c = local_1c;
    **local_20 = local_18;
    goto LAB_fff0996e;
   }
  }
 }
 else if (uVar4 == 9) {
  if (local_34 == 3) {
   pbVar8 = &DAT_000089c8;
   pbVar5 = local_50;
   for (iVar13 = 3; iVar13 != 0; iVar13 = iVar13 + -1) {
    *pbVar5 = *pbVar8;
    pbVar5 = pbVar5 + 1;
    pbVar8 = pbVar8 + 1;
   }
   iVar13 = sub_FFF1AAD3(local_50,3);
   if (iVar13 != 0) {
    local_4c = 0;
    local_4b = local_50[0];
    local_4a = local_50[1];
    local_49 = local_50[2];
    uVar3 = sub_FFF1A995((ushort *)&local_4c);
    if (((uVar3 == (uVar3 / 10) * 10) &&
      (puVar11 = (undefined *)(uVar3 / 10), (undefined *)0x4f < puVar11)) &&
     (puVar11 < &DAT_0000ea60)) {
     *(short *)*local_2c = (short)puVar11;
     goto LAB_fff0996e;
    }
   }
  }
 }
 else if (uVar4 == 10) {
  if ((local_34 == 1) && (uVar3 = sub_FFF082E7(DAT_000089c8), uVar3 != 0xff)) {
   bVar6 = (DAT_0000af1c & 1) != 0;
   uVar4 = (uint)*(byte *)(local_2c + 4);
   if ((bVar6) && ((DAT_0000af1d & 0x80) != 0)) {
    uVar4 = 1;
   }
   if (((int)(uint)*(byte *)(local_2c + 3) <= (int)uVar3) && ((int)uVar3 <= (int)uVar4)) {
    if ((bVar6) && (((DAT_0000af1d & 0x80) != 0 && (uVar3 == 1)))) {
     uVar3 = 2;
    }
    **local_2c = (char)uVar3;
    goto LAB_fff0996e;
   }
  }
 }
 else if (uVar4 == 0xb) {
  if ((local_34 == 4) && (iVar13 = sub_FFF1AAD3(&DAT_000089c8,4), iVar13 != 0)) {
   uVar3 = sub_FFF1A96B((ushort *)&DAT_000089c8);
   if (uVar3 - (int)uVar3 % 100 == 2000) {
    local_48 = (undefined1)((int)uVar3 % 100);
    uVar4 = sub_FFF1A958((uint)DAT_000089ca);
    local_47 = (byte)uVar4;
    uVar4 = sub_FFF1A958((uint)DAT_000089cb);
    local_46 = (undefined1)uVar4;
    uVar3 = sub_FFF1B4E3(uVar3,(uint)local_47,uVar4);
    if ((uVar3 & 0xff) != 0) {
     sub_FFF2CBE2(0x7b,(int)&local_48);
     if ((DAT_0000c0d9 != 0x26) || (DAT_0000341e != 0x7b)) goto LAB_fff0996e;
     goto LAB_fff098f6;
    }
   }
  }
 }
 else if (uVar4 == 0xc) {
  if (((local_34 == 2) && (iVar13 = sub_FFF1AAD3(&DAT_000089c8,2), iVar13 != 0)) &&
   ((DAT_000089c8 < 0x24 && (DAT_000089c9 < 0x5a)))) {
   uVar3 = sub_FFF1A958((uint)DAT_000089c8);
   local_3c = (undefined1)uVar3;
   uVar3 = sub_FFF1A958((uint)DAT_000089c9);
   local_3b = (undefined1)uVar3;
   local_3a = 0;
   sub_FFF2CBE2(0x7e,(int)auStack_40);
   if ((DAT_0000c0d9 != 0x26) || (DAT_0000341e != 0x7e)) goto LAB_fff0996e;
LAB_fff098f6:
   sub_FFF3BF6F();
   goto LAB_fff0996e;
  }
 }
 else if ((((uVar4 == 0xe) && (local_34 == 2)) &&
     (iVar13 = sub_FFF1AAED(-0x67eef,&DAT_000089c8,1), iVar13 != 0)) &&
     (iVar13 = sub_FFF1AAED(-0x67ecf,&DAT_000089c9,1), iVar13 != 0)) {
  sub_FFF4311E();
  iVar13 = (uint)(byte)((char)local_30 + 0x54) * 2;
  (&DAT_0000c3ab)[iVar13] = DAT_000089c8;
  (&DAT_0000c3ac)[iVar13] = DAT_000089c9;
  sub_FFF43139();
  sub_FFF4A2BD();
  iVar13 = sub_FFF3C334(0x6d);
  if (iVar13 != 0) {
   sub_FFF1104E();
   sub_FFF3C300(0x6d);
  }
  goto LAB_fff0996e;
 }
 if (local_28 != '\0') {
  return local_28;
 }
LAB_fff0996e:
 uVar1 = local_30;
 if ((local_30 == 100) || (local_30 == 0x65)) {
  sub_FFF4FED7();
 }
 sub_FFF2BE08((uint)local_30);
 if ((uVar1 == 100) || (uVar1 == 0x65)) {
  sub_FFF4FED7();
 }
 return '\0';
}

/* @@ 0xFFF09993 sub_FFF09993 | 84B | ghidra | callers(0):  */
undefined4 sub_FFF09993(byte param_1)
{
 byte bVar1;
 ushort uVar2;
 uint uVar3;
 int iVar4;
 char cVar5;
 int iVar6;
 undefined4 uVar7;
 uVar3 = sub_FFF08C88((ushort *)&DAT_000089c6);
 uVar7 = 2;
 iVar6 = 1;
 if (uVar3 == 0xffff) {
  return 2;
 }
 iVar4 = uVar3 * 4;
 cVar5 = (&DAT_fff88283)[iVar4];
 bVar1 = (&DAT_fff88282)[iVar4];
 uVar2 = *(ushort *)(&DAT_fff88284 + iVar4);
 if (cVar5 == '\0') {
  iVar6 = sub_FFF08D70(bVar1,param_1,(uint)uVar2);
 }
 else if (cVar5 == '\x01') {
  cVar5 = sub_FFF0911D((uint)bVar1,(uint3)param_1,uVar2);
  iVar6 = (int)cVar5;
 }
 else if (cVar5 == '\x02') {
  cVar5 = sub_FFF08DD6(bVar1,(uint)param_1,(uint)uVar2);
  iVar6 = (int)cVar5;
 }
 if (iVar6 == 0) {
  uVar7 = 0;
 }
 return uVar7;
}

/* @@ 0xFFF099E7 sub_FFF099E7 | 181B | ghidra | callers(0):  */
undefined4 sub_FFF099E7(char param_1)
{
 uint uVar1;
 char cVar2;
 bool bVar3;
 byte bVar4;
 undefined4 uVar5;
 uVar5 = 2;
 if ((DAT_0000d3be & 0x80) != 0) {
  return 2;
 }
 uVar1 = (uint)DAT_0000d5c5;
 bVar4 = DAT_000089c6;
 if (param_1 == '\x02') {
  if (DAT_000089c6 == 0) {
   if (DAT_000089c7 == 0) goto LAB_fff09a25;
  }
  else if ((DAT_000089c7 != 0) && (DAT_000089c7 < 4)) goto LAB_fff09a25;
  bVar4 = 0xff;
 }
LAB_fff09a25:
 cVar2 = sub_FFF435AA();
 if (((cVar2 == '\0') && (bVar4 < 2)) &&
  ((bVar4 == 0 || (bVar3 = sub_FFF0E4BE(uVar1 & 0xf), bVar3)))) {
  sub_FFF0589B();
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF205B6();
  if ((bVar4 & 1) == 0) {
   DAT_0000d5c6 = DAT_0000d5c6 & 0x7f;
  }
  else {
   DAT_0000d5c6 = DAT_0000d5c6 | 0x80;
  }
  if ((bVar4 == 0) || (param_1 == '\x01')) {
   cVar2 = sub_FFF20532(uVar1 & 0xf,bVar4);
   DAT_0000d5c5 = DAT_0000d5c5 & 0xf | cVar2 << 4;
  }
  else {
   DAT_0000d5c5 = DAT_0000d5c5 & 0xf | (DAT_000089c7 - 1) * '\x10';
  }
  sub_FFF205B6();
  sub_FFF3EED3();
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF09A9C sub_FFF09A9C | 23B | ghidra | callers(0):  */
undefined4 sub_FFF09A9C(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 3) {
  sub_FFF1F289(DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF09AB3 sub_FFF09AB3 | 97B | ghidra | callers(0):  */
undefined4 sub_FFF09AB3(void)
{
 byte bVar1;
 byte bVar2;
 char cVar3;
 char cVar4;
 undefined4 uVar5;
 bVar2 = DAT_000089c6;
 uVar5 = 2;
 if (DAT_000089c6 < 2) {
  cVar3 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
  bVar1 = DAT_0000d5f2 >> 4;
  cVar4 = sub_FFF1A920(DAT_0000d5e9,(int)cVar3,(uint)bVar1);
  if (cVar4 != -1) {
   sub_FFF1A938(DAT_0000d5e9,(int)cVar3,(uint)bVar1,bVar2);
   uVar5 = 0;
  }
 }
 return uVar5;
}

/* @@ 0xFFF09B14 sub_FFF09B14 | 56B | ghidra | callers(0):  */
undefined4 sub_FFF09B14(void)
{
 byte bVar1;
 byte bVar2;
 bool bVar3;
 undefined4 uVar4;
 bVar1 = DAT_000089c6;
 uVar4 = 2;
 if (DAT_000089c6 < 3) {
  bVar2 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
  bVar3 = sub_FFF2149F((uint)bVar2);
  if (bVar3) {
   sub_FFF214CF(bVar1,(uint)bVar2);
   uVar4 = 0;
  }
 }
 return uVar4;
}

/* @@ 0xFFF09B4C sub_FFF09B4C | 113B | ghidra | callers(0):  */
undefined4 sub_FFF09B4C(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar1 = (uint)DAT_000089c6;
 uVar3 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_0000e9df != '\0')) && (uVar1 < 3)) &&
  ((cVar2 = sub_FFF435AA(), cVar2 == '\0' &&
   ((((DAT_0000d5a8 & 0x80) == 0 || (cVar2 = sub_FFF1D6DD(), cVar2 != '\x05')) ||
   ((DAT_0000d5c6 & 0x1f) >> 3 == uVar1)))))) {
  DAT_0000d5c6 = DAT_0000d5c6 & 0xe7 | (byte)((uVar1 & 3) << 3);
  sub_FFF3EEF8();
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF09BBD sub_FFF09BBD | 9B | ghidra | callers(0):  */
undefined4 sub_FFF09BBD(void)
{
 sub_FFF1CF2E(3);
 return 0;
}

/* @@ 0xFFF09BC6 sub_FFF09BC6 | 39B | ghidra | callers(0):  */
undefined4 sub_FFF09BC6(void)
{
 undefined4 uVar1;
 undefined1 uVar2;
 uVar1 = 2;
 if (((DAT_0000af1c & 0x10) != 0) && (DAT_000089c6 < 2)) {
  uVar2 = 5;
  if (DAT_000089c6 != 0) {
   uVar2 = 4;
  }
  sub_FFF1CF2E(uVar2);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF09BED sub_FFF09BED | 60B | ghidra | callers(0):  | strings: SX-3393 DV CheckSX-3393 Adjust */
undefined4 sub_FFF09BED(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF7B5FB(&DAT_000089c6,"SX-3393 DV CheckSX-3393 Adjust",0x10);
 uVar2 = 2;
 if (((iVar1 == 0) && (DAT_0000aaf5 == '\0')) && (DAT_0000e9df != '\0')) {
  DAT_0000aaf5 = '\x01';
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF09C29 sub_FFF09C29 | 36B | ghidra | callers(0):  */
undefined4 sub_FFF09C29(void)
{
 if ((DAT_00008912 & 2) == 0) {
  return 2;
 }
 if (DAT_0000893a == '\0') {
  DAT_00008937 = 0x102;
  DAT_00008939 = 0;
 }
 return 0;
}

/* @@ 0xFFF09C4D sub_FFF09C4D | 38B | ghidra | callers(0):  */
undefined4 sub_FFF09C4D(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF7B5FB(&DAT_000089c6,"SX-3393 Adjust",0xe);
 uVar2 = 2;
 if (iVar1 == 0) {
  sub_FFF1CF2E(1);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF09C73 sub_FFF09C73 | 20B | ghidra | callers(0):  */
undefined4 sub_FFF09C73(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_00002c16 == '\0') {
  sub_FFF1CF2E(2);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF09C87 sub_FFF09C87 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF09C87(char param_1)
{
 int iVar1;
 uint uVar2;
 undefined4 uVar3;
 ushort auStack_8 [2];
 sub_FFF0735C((undefined1 *)auStack_8,&DAT_000089c6,param_1);
 iVar1 = sub_FFF08304(auStack_8);
 uVar3 = 2;
 if ((iVar1 != 0xffff) && (uVar2 = sub_FFF03751((ushort)iVar1), uVar2 == 0)) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF09CB5 sub_FFF09CB5 | 18B | ghidra | callers(0):  */
undefined4 sub_FFF09CB5(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF03794();
 uVar2 = 2;
 if (iVar1 == 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF09CC7 sub_FFF09CC7 | 72B | ghidra | callers(0):  */
undefined4 sub_FFF09CC7(char param_1)
{
 ushort uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 undefined4 uVar5;
 byte abStack_14 [4];
 undefined4 local_10;
 uVar5 = 2;
 uVar2 = sub_FFF082E7(DAT_000089c6);
 if (uVar2 != 0xff) {
  sub_FFF0736E(abStack_14,&DAT_000089c7,param_1 - 1);
  uVar3 = sub_FFF07414(abStack_14);
  local_10._0_1_ = (char)(uVar3 >> 0x18);
  if (local_10._0_1_ == '\0') {
   local_10._2_2_ = (ushort)uVar3;
   uVar1 = local_10._2_2_;
   local_10 = uVar3;
   iVar4 = sub_FFF037BC((byte)uVar2,uVar1);
   if (iVar4 == 0) {
    uVar5 = 0;
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF09D0F sub_FFF09D0F | 127B | ghidra | callers(0):  */
undefined4 sub_FFF09D0F(byte param_1)
{
 char cVar1;
 undefined4 uVar2;
 byte abStack_14 [4];
 char cStack_10;
 undefined1 uStack_f;
 uVar2 = 2;
 if (DAT_0000bf33 == '\0') {
  cVar1 = sub_FFF435AA();
  if ((cVar1 == '\0') && ((DAT_0000d3be & 0x80) == 0)) {
   sub_FFF0736E(abStack_14,&DAT_000089c6,param_1);
   sub_FFF0744C(abStack_14);
   if (cStack_10 == '\0') {
    DAT_0000d5c8 = uStack_f;
    sub_FFF3EEF8();
    if ((DAT_0000c101 & 3) == 0) {
     sub_FFF423A3();
    }
    uVar2 = 0;
   }
  }
 }
 return uVar2;
}

/* @@ 0xFFF09D14 sub_FFF09D14 | 122B | ghidra | callers(0):  */
undefined4 sub_FFF09D14(byte param_1)
{
 char cVar1;
 undefined4 uVar2;
 byte abStack_14 [4];
 char local_10;
 undefined1 local_f;
 uVar2 = 2;
 if (DAT_0000bf33 == '\0') {
  cVar1 = sub_FFF435AA();
  if ((cVar1 == '\0') && ((DAT_0000d3be & 0x80) == 0)) {
   sub_FFF0736E(abStack_14,&DAT_000089c6,param_1);
   sub_FFF0744C(abStack_14);
   if (local_10 == '\0') {
    DAT_0000d5c9 = local_f;
    sub_FFF3EEF8();
    if ((DAT_0000c101 & 3) == 1) {
     sub_FFF423A3();
    }
    uVar2 = 0;
   }
  }
 }
 return uVar2;
}

/* @@ 0xFFF09D8E sub_FFF09D8E | 119B | ghidra | callers(0):  */
undefined4 sub_FFF09D8E(byte param_1)
{
 char cVar2;
 uint uVar1;
 undefined4 uVar3;
 byte abStack_10 [4];
 undefined4 local_c;
 uVar3 = 2;
 if (DAT_0000bf33 == '\0') {
  cVar2 = sub_FFF435AA();
  if ((cVar2 == '\0') && ((DAT_0000d3be & 0x80) == 0)) {
   sub_FFF0736E(abStack_10,&DAT_000089c6,param_1);
   uVar1 = sub_FFF0749A(abStack_10);
   local_c._0_1_ = (char)(uVar1 >> 0x18);
   if (local_c._0_1_ == '\0') {
    local_c._1_1_ = (undefined1)(uVar1 >> 0x10);
    DAT_0000d5ca = local_c._1_1_;
    if ((uVar1 & 0x100) == 0) {
     DAT_0000d5c7 = DAT_0000d5c7 & 0x7f;
    }
    else {
     DAT_0000d5c7 = DAT_0000d5c7 | 0x80;
    }
    if ((uVar1 & 1) == 0) {
     DAT_0000d5c6 = DAT_0000d5c6 & 0xfe;
    }
    else {
     DAT_0000d5c6 = DAT_0000d5c6 | 1;
    }
    local_c = uVar1;
    sub_FFF3EEF8();
    if ((DAT_0000c101 & 3) == 2) {
     sub_FFF423A3();
    }
    uVar3 = 0;
   }
  }
 }
 return uVar3;
}

/* @@ 0xFFF09E05 sub_FFF09E05 | 100B | ghidra | callers(0):  */
undefined4 sub_FFF09E05(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar3 = 2;
 uVar1 = sub_FFF082E7(DAT_000089c6);
 if (((((DAT_0000d3be & 0x80) == 0) && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) &&
   (DAT_0000e9df != '\0')) &&
  ((uVar1 != 0xff &&
   ((((DAT_0000d5a8 & 0x80) == 0 || (cVar2 = sub_FFF1D6DD(), cVar2 != '\x05')) ||
   (uVar1 == DAT_0000d5cf)))))) {
  DAT_0000d5cf = (byte)uVar1;
  sub_FFF3EEF8();
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF09E69 sub_FFF09E69 | 80B | ghidra | callers(0):  */
undefined4 sub_FFF09E69(void)
{
 byte bVar1;
 char cVar2;
 undefined4 uVar3;
 bVar1 = DAT_000089c6;
 uVar3 = 2;
 if ((DAT_000089c6 < 2) &&
  ((DAT_000089c6 == 0 ||
   ((((DAT_0000c2c0 == '\0' && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) &&
    (DAT_0000da87 != '\x02')) && ((DAT_0000e9e6 & 0x80) == 0)))))) {
  if ((bVar1 & 1) == 0) {
   DAT_0000d5a8 = DAT_0000d5a8 & 0xdf;
  }
  else {
   DAT_0000d5a8 = DAT_0000d5a8 | 0x20;
  }
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF09EB9 sub_FFF09EB9 | 20B | ghidra | callers(2): sub_FFF09ECD, sub_FFF09FD2 */
undefined4 sub_FFF09EB9(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((((DAT_0000da92 & 0x10) == 0) || ((DAT_0000da92 & 0x20) != 0)) || ((DAT_0000da92 & 0x40) != 0)
  ) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF09ECD sub_FFF09ECD | 261B | ghidra | callers(1): sub_FFF0A010 */
undefined4 sub_FFF09ECD(char param_1)
{
 int iVar1;
 char cVar2;
 iVar1 = sub_FFF425F8();
 if (iVar1 == 0) {
  if (param_1 == '\0') {
   if ((DAT_00008912 & 0x80) != 0) {
    sub_FFF4265D();
   }
   if (DAT_00008913 == '\0') {
    return 0;
   }
   cVar2 = '\0';
LAB_fff09f71:
   sub_FFF05085(cVar2);
   return 0;
  }
  if (param_1 == '\x01') {
   if (DAT_00008913 != '\0') {
    return 0;
   }
   if (((DAT_00008912 & 2) != 0) || ((DAT_0000c0d0 & 8) == 0)) {
    cVar2 = '\x01';
    goto LAB_fff09f71;
   }
  }
  else {
   if ((DAT_00008912 & 0x80) != 0) {
    return 0;
   }
   iVar1 = sub_FFF0E697();
   if (((iVar1 == 0) && (((DAT_00008912 & 2) != 0 || ((DAT_0000c0d0 & 8) == 0)))) &&
    (((DAT_0000d5a8 & 0x80) == 0 || (cVar2 = sub_FFF1D6DD(), cVar2 != '\x05')))) {
    sub_FFF42629();
    return 0;
   }
  }
 }
 else {
  if (param_1 == '\0') {
   if ((DAT_0000da92 & 0x80) != 0) {
    sub_FFF426DA();
   }
   iVar1 = sub_FFF09EB9();
   if (iVar1 == 0) {
    return 0;
   }
   sub_FFF426FB();
   return 0;
  }
  if (param_1 == '\x01') {
   iVar1 = sub_FFF09EB9();
   if (iVar1 != 0) {
    return 0;
   }
  }
  else if (param_1 != '\x02') {
   return 0;
  }
  if ((DAT_0000da92 & 0x80) != 0) {
   return 0;
  }
  iVar1 = sub_FFF0E697();
  if ((iVar1 == 0) && (((DAT_0000d5a8 & 0x80) == 0 || (cVar2 = sub_FFF1D6DD(), cVar2 != '\x05'))))
  {
   sub_FFF426A9();
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF09FD2 sub_FFF09FD2 | 62B | ghidra | callers(1): sub_FFF0B6B3 */
undefined4 sub_FFF09FD2(void)
{
 int iVar1;
 iVar1 = sub_FFF425F8();
 if (iVar1 == 0) {
  if ((DAT_00008912 & 0x80) == 0) {
   if (DAT_00008913 == '\0') {
    return 0;
   }
   return 1;
  }
 }
 else if ((DAT_0000da92 & 0x80) == 0) {
  iVar1 = sub_FFF09EB9();
  if (iVar1 == 0) {
   return 0;
  }
  return 1;
 }
 return 2;
}

/* @@ 0xFFF0A010 sub_FFF0A010 | 67B | ghidra | callers(0):  */
undefined4 sub_FFF0A010(void)
{
 byte bVar1;
 bool bVar3;
 int iVar2;
 undefined4 uVar4;
 bVar1 = DAT_000089c6;
 uVar4 = 2;
 if (DAT_000089c6 < 3) {
  bVar3 = sub_FFF3A18B();
  sub_FFF0589B();
  iVar2 = sub_FFF425CF();
  if (((iVar2 == 0) && (DAT_0000893a == '\0')) && (iVar2 = sub_FFF09ECD(bVar1), iVar2 == 0)) {
   uVar4 = 0;
  }
  else if (bVar3) {
   uVar4 = 1;
  }
 }
 return uVar4;
}

/* @@ 0xFFF0A053 sub_FFF0A053 | 20B | ghidra | callers(5): sub_FFF0A067, sub_FFF17882, sub_FFF1E125, sub_FFF4184B, sub_FFF43325 */
bool sub_FFF0A053(void)
{
 bool bVar1;
 bVar1 = (DAT_0000d5a8 & 1) != 0;
 if (bVar1) {
  DAT_0000d5a8 = DAT_0000d5a8 & 0xfe;
  sub_FFF4341F();
 }
 return bVar1;
}

/* @@ 0xFFF0A067 sub_FFF0A067 | 21B | ghidra | callers(3): sub_FFF107BA, sub_FFF10DEE, sub_FFF1E125 */
bool sub_FFF0A067(void)
{
 bool bVar1;
 bVar1 = sub_FFF0A053();
 if (bVar1) {
  sub_FFF05BD0(2);
 }
 return bVar1;
}

/* @@ 0xFFF0A07C sub_FFF0A07C | 82B | ghidra | callers(0):  */
undefined4 sub_FFF0A07C(void)
{
 if (1 < DAT_000089c6) {
  return 2;
 }
 if (((DAT_0000b5b6 & 0x40) == 0) &&
  (((DAT_0000c0cf & 4) != 0 || ((DAT_0000aa3f._0_1_ & 0x20) == 0)))) {
  if ((DAT_000089c6 & 1) == 0) {
   DAT_0000d5a8 = DAT_0000d5a8 & 0xfe;
  }
  else {
   DAT_0000d5a8 = DAT_0000d5a8 | 1;
  }
  if ((DAT_0000d5a8 & 1) == 0) {
   sub_FFF4341F();
  }
  else {
   DAT_0000b1ec = _DAT_0000b5c4;
  }
 }
 return 0;
}

/* @@ 0xFFF0A0CE sub_FFF0A0CE | 34B | ghidra | callers(0):  */
undefined4 sub_FFF0A0CE(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  DAT_0000c432 = DAT_000089c6;
  sub_FFF2BE08(99);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A0F0 sub_FFF0A0F0 | 266B | ghidra | callers(0):  */
undefined4 sub_FFF0A0F0(char param_1)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 undefined4 uVar7;
 byte abStack_28 [4];
 undefined1 auStack_24 [4];
 uint local_20;
 uint local_1c;
 uVar7 = 2;
 uVar1 = sub_FFF082E7(DAT_000089c6);
 if ((uVar1 == 0) || (0x1e < (int)uVar1)) goto LAB_fff0a1ed;
 if (param_1 == '\f') {
  sub_FFF1ABEE(auStack_24,&DAT_000089c7,5);
  uVar2 = sub_FFF07324(abStack_28);
  sub_FFF1ABEE(auStack_24,&DAT_000089cd,5);
  uVar3 = sub_FFF07324(abStack_28);
  if ((((DAT_000089cc != '-') || (uVar2 == 0)) || (uVar3 == 0)) || (uVar3 < uVar2))
  goto LAB_fff0a1ed;
  uVar1 = uVar1 - 1 & 0xff;
  sub_FFF295CD((int *)&local_1c,(int *)&local_20,uVar1);
  if ((((local_1c != 0) && (uVar2 <= local_1c)) || ((local_20 != 0 && (local_20 <= uVar3)))) ||
   ((uVar4 = sub_FFF0E548(uVar2,'\0'), (uVar4 & 0x80) != 0 ||
    (uVar5 = sub_FFF0E548(uVar3,'\0'), uVar5 != uVar4)))) goto LAB_fff0a1ed;
  (&DAT_0000c1c0)[uVar1 * 2] = uVar2;
  (&DAT_0000c1c4)[uVar1 * 2] = uVar3;
 }
 else {
  if ((param_1 != '\x02') || (DAT_000089c7 != -1)) goto LAB_fff0a1ed;
  uVar1 = uVar1 - 1 & 0xff;
  (&DAT_0000c1c0)[uVar1 * 2] = 0;
  (&DAT_0000c1c4)[uVar1 * 2] = 0;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 iVar6 = sub_FFF3C35B(0x6c);
 uVar7 = 0;
 if (iVar6 != 0) {
  sub_FFF1104E();
  sub_FFF3C300(0x41);
 }
LAB_fff0a1ed:
 DAT_0000d5ab = DAT_0000d5ab | 0x80;
 return uVar7;
}

/* @@ 0xFFF0A1FA sub_FFF0A1FA | 135B | ghidra | callers(0):  */
undefined4 sub_FFF0A1FA(uint param_1)
{
 int iVar1;
 char cVar3;
 byte *pbVar2;
 undefined1 *puVar4;
 uint uVar5;
 undefined4 uVar6;
 byte abStack_18 [12];
 uVar5 = param_1 & 0xff;
 uVar6 = 2;
 if (((DAT_0000e9df != '\0') && (iVar1 = sub_FFF1AAED(-0x67f4f,&DAT_000089c6,uVar5), iVar1 != 0))
  && (((DAT_0000d5a8 & 0x80) == 0 ||
    ((cVar3 = sub_FFF1D6DD(), cVar3 != '\x05' ||
     (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_000089c6,uVar5), iVar1 == 0)))))) {
  pbVar2 = abStack_18;
  sub_FFF3C536();
  puVar4 = &DAT_000089c6;
  for (; uVar5 != 0; uVar5 = uVar5 - 1) {
   *pbVar2 = *puVar4;
   pbVar2 = pbVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  sub_FFF4E555(DAT_0000c798,abStack_18);
  sub_FFF4EECD(abStack_18,(uint)DAT_0000c798);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  uVar6 = 0;
 }
 return uVar6;
}

/* @@ 0xFFF0A281 sub_FFF0A281 | 313B | ghidra | callers(0):  */
undefined4 sub_FFF0A281(uint param_1)
{
 char cVar3;
 int iVar1;
 char *pcVar2;
 char *pcVar4;
 undefined4 uVar5;
 char acStack_40 [8];
 char acStack_38 [8];
 char acStack_30 [8];
 char acStack_28 [8];
 char acStack_20 [8];
 char acStack_18 [8];
 uVar5 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_0000e9df != '\0')) && (DAT_0000bf33 == '\0')) &&
  (cVar3 = sub_FFF435AA(), cVar3 == '\0')) {
  iVar1 = sub_FFF1AAED(-0x67f4f,&DAT_000089c6,param_1 & 0xff);
  if (iVar1 != 0) {
   sub_FFF57B6D(acStack_40,&DAT_0000d3ce + (uint)DAT_0000d5ad * 0x24);
   sub_FFF57B6D(acStack_38,&DAT_0000d3d5 + (uint)DAT_0000d5ad * 0x24);
   sub_FFF57B6D(acStack_30,&DAT_0000d3dc + (uint)DAT_0000d5ad * 0x24);
   if ((DAT_0000d5a8 & 0x80) != 0) {
    cVar3 = sub_FFF1D6DD();
    if (cVar3 == '\x05') {
     iVar1 = sub_FFF7B5FB(acStack_40,&DAT_000089c6,8);
     if (iVar1 != 0) {
      return 2;
     }
     iVar1 = sub_FFF7B5FB(acStack_38,&DAT_000089ce,8);
     if (iVar1 != 0) {
      return 2;
     }
     iVar1 = sub_FFF7B5FB(acStack_30,&DAT_000089d6,8);
     if (iVar1 != 0) {
      return 2;
     }
    }
   }
   if ((DAT_000089d5 != 'G') || (iVar1 = sub_FFF7B5FB(&DAT_000089d6,&DAT_fff98234,8), iVar1 == 0)
    ) {
    sub_FFF3C566();
    sub_FFF3C582();
    pcVar2 = acStack_28;
    pcVar4 = &DAT_000089c6;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar2 = *pcVar4;
     pcVar2 = pcVar2 + 1;
     pcVar4 = pcVar4 + 1;
    }
    sub_FFF4E48E(acStack_28);
    pcVar2 = acStack_20;
    pcVar4 = &DAT_000089ce;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar2 = *pcVar4;
     pcVar2 = pcVar2 + 1;
     pcVar4 = pcVar4 + 1;
    }
    pcVar2 = acStack_18;
    pcVar4 = &DAT_000089d6;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar2 = *pcVar4;
     pcVar2 = pcVar2 + 1;
     pcVar4 = pcVar4 + 1;
    }
    sub_FFF4E4FC(acStack_18);
    sub_FFF4E4AB(acStack_20);
    sub_FFF3C51B();
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    uVar5 = 0;
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF0A3BA sub_FFF0A3BA | 163B | ghidra | callers(0):  */
undefined4 sub_FFF0A3BA(uint param_1)
{
 int iVar1;
 byte *pbVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 uint uVar5;
 undefined4 uVar6;
 byte abStack_20 [20];
 uVar5 = param_1 & 0xff;
 uVar6 = 2;
 if (DAT_0000e9df != '\0') {
  if ((uVar5 == 1) && (DAT_000089c6 == -1)) {
   DAT_0000c797 = 0;
   DAT_0000d696 = 0;
  }
  else {
   iVar1 = sub_FFF1AAED(-0x67f2f,(byte *)&DAT_000089c6,uVar5);
   pbVar2 = abStack_20;
   pbVar3 = abStack_20;
   if (iVar1 == 0) {
    return 2;
   }
   for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pbVar2 = 0x20;
    pbVar2 = pbVar2 + 1;
   }
   puVar4 = &DAT_000089c6;
   for (; uVar5 != 0; uVar5 = uVar5 - 1) {
    *pbVar3 = *puVar4;
    pbVar3 = pbVar3 + 1;
    puVar4 = puVar4 + 1;
   }
   uVar5 = (uint)DAT_0000c797;
   if (uVar5 == 0) {
    uVar5 = 1;
    DAT_0000c797 = 1;
    DAT_0000d696 = 1;
   }
   sub_FFF4DF2A(abStack_20,uVar5);
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  iVar1 = sub_FFF3C35B(0xa2);
  uVar6 = 0;
  if (iVar1 != 0) {
   sub_FFF3C300(0xa0);
  }
 }
 return uVar6;
}

/* @@ 0xFFF0A45D sub_FFF0A45D | 57B | ghidra | callers(0):  */
undefined4 sub_FFF0A45D(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (((DAT_000089c6 == '\0') && (DAT_000089c7 < 2)) && (DAT_0000e9df != '\0')) {
  if ((DAT_000089c7 & 1) == 0) {
   DAT_00008a3c = DAT_00008a3c & 0x7f;
  }
  else {
   DAT_00008a3c = DAT_00008a3c | 0x80;
  }
  if ((DAT_00008a3c & 0x80) != 0) {
   DAT_00008a43 = DAT_000089c3;
  }
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A496 sub_FFF0A496 | 57B | ghidra | callers(0):  */
undefined4 sub_FFF0A496(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (((DAT_000089c6 == '\0') && (DAT_000089c7 < 2)) && (DAT_0000e9df != '\0')) {
  if ((DAT_000089c7 & 1) == 0) {
   DAT_00008a3c = DAT_00008a3c & 0xbf;
  }
  else {
   DAT_00008a3c = DAT_00008a3c | 0x40;
  }
  if ((DAT_00008a3c & 0x40) != 0) {
   DAT_00008a43 = DAT_000089c3;
  }
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A4CF sub_FFF0A4CF | 90B | ghidra | callers(0):  */
undefined4 sub_FFF0A4CF(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (((DAT_000089c6 == '\0') && (DAT_000089c7 < 2)) && (DAT_0000e9df != '\0')) {
  if ((DAT_000089c7 & 1) == 0) {
   DAT_00008a3c = DAT_00008a3c & 0xdf;
  }
  else {
   DAT_00008a3c = DAT_00008a3c | 0x20;
  }
  DAT_0000d617 = sub_FFF4E3C5();
  DAT_00008a3e = DAT_00008a3e & 0xdf;
  if ((DAT_00008a3c & 0x20) != 0) {
   DAT_00008a43 = DAT_000089c3;
  }
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A529 sub_FFF0A529 | 128B | ghidra | callers(0):  */
undefined4 sub_FFF0A529(uint param_1)
{
 byte bVar1;
 char cVar5;
 uint uVar2;
 uint uVar3;
 int iVar4;
 undefined4 uVar6;
 byte local_10;
 undefined2 uStack_f;
 cVar5 = sub_FFF435AA();
 uVar6 = 2;
 if (cVar5 == '\0') {
  uVar2 = sub_FFF10C0D();
  uVar3 = uVar2;
  if ((int)uVar2 < 0) {
   uVar3 = -uVar2;
  }
  sub_FFF1AA0A((int)&local_10,uVar3 & 0xffff,3);
  if ((int)uVar2 < 0) {
   local_10 = 1;
  }
  sub_FFF1ABEE((undefined1 *)((int)&uStack_f + 1),&DAT_000089c6,param_1 & 0xff);
  iVar4 = sub_FFF1AAD3(&local_10,3);
  bVar1 = local_10;
  if (((iVar4 != 0) && (local_10 < 2)) && (iVar4 = sub_FFF1A96B(&uStack_f), iVar4 < 10000)) {
   if (bVar1 != 0) {
    iVar4 = -(int)(short)iVar4;
   }
   cVar5 = sub_FFF2165E();
   if (cVar5 == '\x01') {
    sub_FFF05884();
   }
   sub_FFF10BE0((short)iVar4);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   uVar6 = 0;
  }
 }
 return uVar6;
}

/* @@ 0xFFF0A5A9 sub_FFF0A5A9 | 56B | ghidra | callers(0):  */
undefined4 sub_FFF0A5A9(void)
{
 byte bVar1;
 char cVar2;
 byte bVar3;
 undefined4 uVar4;
 bVar1 = DAT_000089c6;
 uVar4 = 2;
 if ((DAT_000089c6 < 2) && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) {
  bVar3 = sub_FFF2165E();
  if ((bVar3 != bVar1) && (sub_FFF05884(), bVar1 == 0)) {
   sub_FFF212F5();
  }
  sub_FFF21631(bVar1);
  uVar4 = 0;
 }
 return uVar4;
}

/* @@ 0xFFF0A5E1 sub_FFF0A5E1 | 59B | ghidra | callers(3): sub_FFF0A61C, sub_FFF0A686, sub_FFF0A984 */
undefined4 sub_FFF0A5E1(void)
{
 char cVar2;
 int iVar1;
 undefined4 uVar3;
 uVar3 = 0;
 if (((DAT_0000bf33 != '\0') || (cVar2 = sub_FFF435AA(), cVar2 != '\0')) ||
  (((DAT_0000d408 & 0x80) == 0 &&
   (((DAT_0000d408 & 0x40) != 0 && (iVar1 = sub_FFF2B06D(DAT_0000d409), iVar1 == 0)))))) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF0A61C sub_FFF0A61C | 106B | ghidra | callers(0):  */
undefined4 sub_FFF0A61C(int param_1)
{
 uint uVar1;
 int iVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 uint uVar5;
 undefined4 uVar6;
 uVar6 = 2;
 if ((DAT_000089c5 < 2) && ((iVar2 = sub_FFF0A5E1(), iVar2 == 0 || (DAT_000089c5 != 1)))) {
  DAT_0000d5ae = DAT_000089c5;
  sub_FFF3EA12();
  puVar3 = &DAT_000089c5;
  puVar4 = &DAT_000089c6;
  uVar1 = param_1 - 1U & 0xff;
  for (uVar5 = uVar1; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar3 = *puVar4;
   puVar3 = puVar3 + 1;
   puVar4 = puVar4 + 1;
  }
  uVar6 = sub_FFF0785E(uVar1,(DAT_0000d3be & 0x80) != 0,2);
 }
 return uVar6;
}

/* @@ 0xFFF0A686 sub_FFF0A686 | 92B | ghidra | callers(0):  */
undefined4 sub_FFF0A686(byte param_1)
{
 int iVar1;
 char cVar2;
 undefined4 uVar3;
 byte bVar4;
 uVar3 = 2;
 bVar4 = 0;
 if ((DAT_000089c5 < 2) && ((iVar1 = sub_FFF0A5E1(), iVar1 == 0 || (DAT_000089c5 != 1)))) {
  DAT_0000d5ae = DAT_000089c5;
  sub_FFF3EA12();
  DAT_000089c5 = DAT_000089c6;
  cVar2 = param_1 - 1;
  if ((2 < param_1) && (cVar2 = param_1 - 2, bVar4 = DAT_000089c7, 3 < param_1)) {
   DAT_000089c6 = DAT_000089c8;
  }
  uVar3 = sub_FFF07949(cVar2,'\0',bVar4,2);
 }
 return uVar3;
}

/* @@ 0xFFF0A6E2 sub_FFF0A6E2 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A6E2(void)
{
 return 0;
}

/* @@ 0xFFF0A6E5 sub_FFF0A6E5 | 4B | ghidra | callers(0):  */
undefined1 sub_FFF0A6E5(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF435AA();
 return uVar1;
}

/* @@ 0xFFF0A6E9 sub_FFF0A6E9 | 31B | ghidra | callers(0):  */
undefined4 sub_FFF0A6E9(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if ((DAT_0000bf33 == '\0') && (cVar1 = sub_FFF435AA(), cVar1 == '\0')) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0A708 sub_FFF0A708 | 14B | ghidra | callers(0):  */
bool sub_FFF0A708(void)
{
 return (DAT_0000d3be & 0x80) != 0;
}

/* @@ 0xFFF0A716 sub_FFF0A716 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF0A716(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((DAT_0000d3be & 0x80) == 0) && (DAT_0000e9df != '\0')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A730 sub_FFF0A730 | 4B | ghidra | callers(0):  */
bool sub_FFF0A730(void)
{
 bool bVar1;
 bVar1 = sub_FFF3F6A2();
 return bVar1;
}

/* @@ 0xFFF0A734 sub_FFF0A734 | 65B | ghidra | callers(0):  */
undefined4 sub_FFF0A734(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((((DAT_0000d5f1 & 0x80) == 0) &&
   (!(bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) &&
   (DAT_00003462 == '\x01')) && ((DAT_0000d5a9 & 0x40) == 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A737 sub_FFF0A737 | 62B | ghidra | callers(0):  */
undefined4 sub_FFF0A737(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((((DAT_0000d5f1 & 0x80) == 0) &&
   (!(bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) &&
   (DAT_00003462 == '\x01')) && ((DAT_0000d5a9 & 0x40) == 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A775 sub_FFF0A775 | 15B | ghidra | callers(0):  */
bool sub_FFF0A775(void)
{
 return (DAT_0000d5f1 & 0x80) != 0;
}

/* @@ 0xFFF0A784 sub_FFF0A784 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A784(void)
{
 return 0;
}

/* @@ 0xFFF0A787 sub_FFF0A787 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A787(void)
{
 return 0;
}

/* @@ 0xFFF0A78A sub_FFF0A78A | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A78A(void)
{
 return 0;
}

/* @@ 0xFFF0A78D sub_FFF0A78D | 36B | ghidra | callers(0):  */
undefined4 sub_FFF0A78D(void)
{
 byte bVar2;
 uint uVar1;
 undefined4 uVar3;
 bVar2 = sub_FFF073D9(&DAT_000089c6);
 uVar3 = 0;
 if ((bVar2 == 0) || (uVar1 = sub_FFF0738E((ushort *)&DAT_000089c7), uVar1 == 0)) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF0A7B1 sub_FFF0A7B1 | 17B | ghidra | callers(0):  */
undefined1 sub_FFF0A7B1(void)
{
 undefined1 local_4;
 sub_FFF075B0(&DAT_000089c6);
 return local_4;
}

/* @@ 0xFFF0A7C2 sub_FFF0A7C2 | 11B | ghidra | callers(0):  */
void sub_FFF0A7C2(void)
{
 sub_FFF07836(DAT_000089c6);
 return;
}

/* @@ 0xFFF0A7CD sub_FFF0A7CD | 14B | ghidra | callers(0):  */
bool sub_FFF0A7CD(void)
{
 return DAT_00003462 != '\x01';
}

/* @@ 0xFFF0A7DB sub_FFF0A7DB | 30B | ghidra | callers(0):  */
undefined4 sub_FFF0A7DB(void)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 uVar2 = 1;
 if (((cVar1 != '\x04') && (cVar1 != '\x06')) && (cVar1 != '\x05')) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0A7F9 sub_FFF0A7F9 | 55B | ghidra | callers(0):  */
undefined4 sub_FFF0A7F9(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar1 = sub_FFF08C88((ushort *)&DAT_000089c6);
 uVar3 = 0;
 if ((uVar1 == 0xffff) ||
  ((((&DAT_fff88283)[uVar1 * 4] == '\x02' && ((&DAT_fff88282)[uVar1 * 4] == '\x04')) &&
   (cVar2 = sub_FFF435AA(), cVar2 != '\0')))) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF0A830 sub_FFF0A830 | 27B | ghidra | callers(0):  */
undefined4 sub_FFF0A830(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (((DAT_0000d3be & 0x80) == 0) && (cVar1 = sub_FFF435AA(), cVar1 == '\0')) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0A84B sub_FFF0A84B | 39B | ghidra | callers(0):  */
undefined4 sub_FFF0A84B(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if ((((DAT_0000d3be & 0x80) == 0) && (DAT_0000e9df != '\0')) &&
  (cVar1 = sub_FFF435AA(), cVar1 == '\0')) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0A872 sub_FFF0A872 | 14B | ghidra | callers(0):  */
bool sub_FFF0A872(void)
{
 return DAT_0000e9df == '\0';
}

/* @@ 0xFFF0A880 sub_FFF0A880 | 31B | ghidra | callers(0):  */
undefined4 sub_FFF0A880(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000e9df != '\0') && ((DAT_000089c6 == '\0' || (DAT_000089c6 == '\x02')))) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0A89F sub_FFF0A89F | 53B | ghidra | callers(0):  */
bool sub_FFF0A89F(void)
{
 char cVar1;
 cVar1 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 cVar1 = sub_FFF1A920(DAT_0000d5e9,(int)cVar1,(uint)(DAT_0000d5f2 >> 4));
 return cVar1 == -1;
}

/* @@ 0xFFF0A8D4 sub_FFF0A8D4 | 41B | ghidra | callers(0):  */
undefined4 sub_FFF0A8D4(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_0000d3be & 0x80) != 0) || (DAT_0000bf33 != '\0')) ||
  (cVar1 = sub_FFF435AA(), cVar1 != '\0')) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF0A8FD sub_FFF0A8FD | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A8FD(void)
{
 return 0;
}

/* @@ 0xFFF0A900 sub_FFF0A900 | 24B | ghidra | callers(0):  */
bool sub_FFF0A900(void)
{
 byte bVar1;
 bool bVar2;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 bVar2 = sub_FFF2149F((uint)bVar1);
 return !bVar2;
}

/* @@ 0xFFF0A918 sub_FFF0A918 | 4B | ghidra | callers(0):  */
undefined4 sub_FFF0A918(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF425CF();
 return uVar1;
}

/* @@ 0xFFF0A91C sub_FFF0A91C | 4B | ghidra | callers(0):  */
undefined1 sub_FFF0A91C(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF435AA();
 return uVar1;
}

/* @@ 0xFFF0A920 sub_FFF0A920 | 23B | ghidra | callers(2): sub_FFF0A93A, sub_FFF0B714 */
char sub_FFF0A920(void)
{
 char cVar1;
 char *pcVar2;
 cVar1 = '\0';
 for (pcVar2 = &DAT_000006f0; *pcVar2 != -1; pcVar2 = pcVar2 + 8) {
  cVar1 = cVar1 + '\x01';
 }
 return cVar1;
}

/* @@ 0xFFF0A937 sub_FFF0A937 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A937(void)
{
 return 0;
}

/* @@ 0xFFF0A93A sub_FFF0A93A | 33B | ghidra | callers(0):  */
undefined4 sub_FFF0A93A(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar3 = 1;
 uVar1 = sub_FFF082E7(DAT_000089c6);
 if ((uVar1 != 0) && (cVar2 = sub_FFF0A920(), (int)uVar1 <= (int)cVar2)) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF0A95B sub_FFF0A95B | 3B | ghidra | callers(0):  */
undefined4 sub_FFF0A95B(void)
{
 return 0;
}

/* @@ 0xFFF0A95E sub_FFF0A95E | 30B | ghidra | callers(0):  */
undefined4 sub_FFF0A95E(void)
{
 uint uVar1;
 undefined4 uVar2;
 uVar2 = 1;
 uVar1 = sub_FFF082E7(DAT_000089c6);
 if ((uVar1 != 0) && ((int)uVar1 < 0x1f)) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0A97C sub_FFF0A97C | 4B | ghidra | callers(0):  */
undefined1 sub_FFF0A97C(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF435AA();
 return uVar1;
}

/* @@ 0xFFF0A980 sub_FFF0A980 | 4B | ghidra | callers(0):  */
undefined1 sub_FFF0A980(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF435AA();
 return uVar1;
}

/* @@ 0xFFF0A984 sub_FFF0A984 | 43B | ghidra | callers(0):  */
undefined4 sub_FFF0A984(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (DAT_000089c5 < 2) {
  iVar1 = sub_FFF0A5E1();
  uVar2 = 0;
  if ((iVar1 != 0) && (DAT_000089c5 == 1)) {
   uVar2 = 1;
  }
 }
 return uVar2;
}

/* @@ 0xFFF0A9AF sub_FFF0A9AF | 54B | ghidra | callers(8): sub_FFF0AB3C, sub_FFF0ABEF, sub_FFF0ACC8, sub_FFF0AD23, sub_FFF0B6D1 */
char * sub_FFF0A9AF(undefined1 *param_1,uint param_2,char param_3)
{
 char *pcVar1;
 char local_10;
 undefined1 local_f;
 undefined1 local_e;
 undefined1 local_d;
 undefined1 local_c;
 sub_FFF1AA0A((int)&local_10,param_2,5);
 *param_1 = local_c;
 param_1[1] = local_d;
 param_1[2] = local_e;
 pcVar1 = param_1 + 4;
 param_1[3] = local_f;
 if ((param_3 != '\0') || (local_10 != '\0')) {
  *pcVar1 = local_10;
  pcVar1 = param_1 + 5;
 }
 return pcVar1;
}

/* @@ 0xFFF0A9E5 sub_FFF0A9E5 | 51B | ghidra | callers(3): sub_FFF0AB3C, sub_FFF0AC11, sub_FFF0AD41 */
char * sub_FFF0A9E5(undefined1 *param_1,char param_2,undefined4 param_3,undefined4 param_4,
         undefined4 param_5)
{
 char *pcVar1;
 byte bVar2;
 uint uVar3;
 uVar3 = param_5._0_1_ & 0xf;
 bVar2 = param_5._0_1_ >> 4;
 if ((DAT_0000e9df == '\0') && (uVar3 == 8)) {
  uVar3 = 7;
  bVar2 = 0;
 }
 pcVar1 = param_1 + 1;
 *param_1 = *(undefined1 *)((int)&PTR_DAT_fff98187 + uVar3);
 if (param_2 != '\0') {
  *pcVar1 = bVar2 + 1;
  pcVar1 = param_1 + 2;
 }
 return pcVar1;
}

/* @@ 0xFFF0AA18 sub_FFF0AA18 | 35B | ghidra | callers(1): sub_FFF0BA0F */
undefined1 * sub_FFF0AA18(undefined1 *param_1)
{
 byte in_stack_00000004;
 byte in_stack_00000005;
 *param_1 = *(undefined1 *)((int)&PTR_DAT_fff98187 + (in_stack_00000004 & 0xf));
 param_1[1] = (in_stack_00000005 & 0x80) != 0;
 param_1[2] = (in_stack_00000004 >> 4) + 1;
 return param_1 + 3;
}

/* @@ 0xFFF0AA3B sub_FFF0AA3B | 39B | ghidra | callers(1): sub_FFF0AB3C */
int sub_FFF0AA3B(int param_1)
{
 uint uVar1;
 byte in_stack_00000004;
 uVar1 = (uint)in_stack_00000004;
 *(bool *)param_1 = (in_stack_00000004 & 0x80) != 0;
 *(char *)(param_1 + 1) = (char)((uVar1 & 7) >> 1) * '\x10' + (char)((uVar1 & 0x7f) >> 5);
 *(char *)(param_1 + 2) = (char)(((uVar1 & 0x1f) >> 3) << 4);
 return param_1 + 3;
}

/* @@ 0xFFF0AA62 sub_FFF0AA62 | 42B | ghidra | callers(3): sub_FFF0AB3C, sub_FFF0B65F, sub_FFF0B66A */
undefined1 * sub_FFF0AA62(undefined1 *param_1,uint param_2)
{
 undefined1 local_8;
 undefined1 local_7;
 sub_FFF1A9E2(&local_8,(uint)(ushort)(&DAT_fff885f6)[param_2 & 0xff]);
 *param_1 = 0;
 param_1[1] = local_8;
 param_1[2] = local_7;
 return param_1 + 3;
}

/* @@ 0xFFF0AA8C sub_FFF0AA8C | 40B | ghidra | callers(2): sub_FFF0AB3C, sub_FFF0B675 */
char * sub_FFF0AA8C(char *param_1,uint param_2,char param_3,char param_4)
{
 ushort uVar1;
 *param_1 = param_3 * '\x10' + param_4;
 uVar1 = (&DAT_fff8867c)[param_2 & 0xff];
 param_1[1] = (char)((int)(uint)uVar1 >> 6);
 param_1[2] = ((byte)((int)(uint)uVar1 >> 3) & 7) * '\x10' + ((byte)uVar1 & 7);
 return param_1 + 3;
}

/* @@ 0xFFF0AAB4 sub_FFF0AAB4 | 18B | ghidra | callers(1): sub_FFF0AB3C */
undefined1 * sub_FFF0AAB4(undefined1 *param_1,byte param_2)
{
 uint uVar1;
 uVar1 = sub_FFF1A9C9((uint)param_2);
 *param_1 = (char)uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0AAC6 sub_FFF0AAC6 | 33B | ghidra | callers(4): sub_FFF0AAF5, sub_FFF0AB3C, sub_FFF0AD6C, sub_FFF0B2CD */
undefined1 * sub_FFF0AAC6(undefined1 *param_1,uint param_2)
{
 undefined1 uStack_c;
 undefined1 local_b;
 undefined1 local_a;
 undefined1 local_9;
 sub_FFF1AA0A((int)&uStack_c,param_2,5);
 *param_1 = local_9;
 param_1[1] = local_a;
 param_1[2] = local_b;
 return param_1 + 3;
}

/* @@ 0xFFF0AAE7 sub_FFF0AAE7 | 14B | ghidra | callers(1): sub_FFF0AB3C */
undefined1 * sub_FFF0AAE7(undefined1 *param_1,byte *param_2)
{
 sub_FFF57B6D(param_1,param_2);
 return param_1 + 8;
}

/* @@ 0xFFF0AAF5 sub_FFF0AAF5 | 31B | ghidra | callers(1): sub_FFF0B2CD */
undefined1 * sub_FFF0AAF5(undefined1 *param_1,short param_2)
{
 int iVar1;
 undefined1 *puVar2;
 int iVar3;
 iVar1 = (int)param_2;
 if (iVar1 < 0) {
  iVar3 = -iVar1;
 }
 else {
  iVar3 = iVar1;
 }
 puVar2 = sub_FFF0AAC6(param_1,iVar3 * 1000);
 *puVar2 = iVar1 < 0;
 return puVar2 + 1;
}

/* @@ 0xFFF0AB14 sub_FFF0AB14 | 40B | ghidra | callers(0):  */
undefined1 * sub_FFF0AB14(undefined1 *param_1,short param_2)
{
 uint uVar1;
 uint uVar2;
 undefined1 local_c;
 undefined1 local_b;
 uVar1 = (uint)param_2;
 uVar2 = uVar1;
 if ((int)uVar1 < 0) {
  uVar2 = -uVar1;
 }
 sub_FFF1A9E2(&local_c,uVar2 & 0xffff);
 *param_1 = local_b;
 param_1[1] = local_c;
 param_1[2] = (int)uVar1 < 0;
 return param_1 + 3;
}

