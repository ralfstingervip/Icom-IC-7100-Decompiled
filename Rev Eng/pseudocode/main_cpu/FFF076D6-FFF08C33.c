/* @@ 0xFFF076D6 sub_FFF076D6 | 352B | ghidra | callers(2): sub_FFF0894A, sub_FFF08AAF */
undefined4 sub_FFF076D6(undefined1 *param_1,uint *param_2)
{
 byte *pbVar1;
 uint uVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined1 *puVar5;
 undefined4 extraout_R2_01;
 undefined4 extraout_R2_02;
 char *pcVar6;
 int iVar7;
 undefined4 uVar8;
 byte abStack_3c [4];
 undefined1 auStack_38 [4];
 char local_34;
 undefined1 local_33;
 char local_30;
 byte local_2f;
 byte local_2e;
 byte local_2d;
 byte local_2c;
 char local_28;
 undefined1 local_27;
 undefined4 local_24;
 char local_20;
 undefined1 local_1f;
 uint local_1c;
 undefined4 local_14;
 undefined4 local_10;
 sub_FFF1ABEE(auStack_38,param_1,5);
 uVar2 = sub_FFF07324(abStack_3c);
 uVar8 = 1;
 if (uVar2 != 0) {
  *param_2 = uVar2;
  sub_FFF075FF(param_1 + 5);
  if (local_34 == '\0') {
   *(undefined1 *)(param_2 + 1) = local_33;
   *(undefined1 *)((int)param_2 + 5) = 0;
   sub_FFF07671(param_1 + 7);
   if (local_30 == '\0') {
    pbVar1 = (byte *)((int)param_2 + 5);
    if ((local_2f & 1) == 0) {
     *pbVar1 = *pbVar1 & 0x7f;
    }
    else {
     *pbVar1 = *pbVar1 | 0x80;
    }
    *(byte *)((int)param_2 + 5) =
      *(byte *)((int)param_2 + 5) & 0x81 | (local_2e & 3) << 1 | (local_2d & 3) << 5 |
      (local_2c & 3) << 3;
    sub_FFF0744C(param_1 + 10);
    if (local_28 == '\0') {
     *(undefined1 *)((int)param_2 + 7) = local_27;
     sub_FFF0744C(param_1 + 0xd);
     if (local_28 == '\0') {
      *(undefined1 *)(param_2 + 2) = local_27;
      uVar2 = sub_FFF0749A(param_1 + 0x10);
      local_24._0_1_ = (char)(uVar2 >> 0x18);
      if (local_24._0_1_ == '\0') {
       local_24._1_1_ = (undefined1)(uVar2 >> 0x10);
       *(undefined1 *)((int)param_2 + 9) = local_24._1_1_;
       pbVar1 = (byte *)((int)param_2 + 6);
       if ((uVar2 & 0x100) == 0) {
        *pbVar1 = *pbVar1 & 0x7f;
       }
       else {
        *pbVar1 = *pbVar1 | 0x80;
       }
       pbVar1 = (byte *)((int)param_2 + 5);
       if ((uVar2 & 1) == 0) {
        *pbVar1 = *pbVar1 & 0xfe;
       }
       else {
        *pbVar1 = *pbVar1 | 1;
       }
       local_24 = uVar2;
       sub_FFF07504(param_1 + 0x13);
       if (local_20 == '\0') {
        *(undefined1 *)((int)param_2 + 0xe) = local_1f;
        uVar2 = sub_FFF0752D(param_1 + 0x14);
        local_1c._0_1_ = (char)(uVar2 >> 0x18);
        if (local_1c._0_1_ == '\0') {
         *(undefined4 *)((int)param_2 + 10) = extraout_R2;
         local_1c = uVar2;
         uVar2 = sub_FFF07582(param_1 + 0x17);
         local_14._0_1_ = (char)(uVar2 >> 0x18);
         local_10 = extraout_R2_00;
         if (local_14._0_1_ == '\0') {
          puVar3 = (undefined1 *)((int)param_2 + 0xf);
          puVar5 = (undefined1 *)((int)&local_14 + 1);
          for (iVar7 = 7; iVar7 != 0; iVar7 = iVar7 + -1) {
           *puVar3 = *puVar5;
           puVar3 = puVar3 + 1;
           puVar5 = puVar5 + 1;
          }
          local_14 = uVar2;
          uVar2 = sub_FFF07582(param_1 + 0x1f);
          local_14._0_1_ = (char)(uVar2 >> 0x18);
          local_10 = extraout_R2_01;
          if (local_14._0_1_ == '\0') {
           puVar3 = (undefined1 *)((int)param_2 + 0x16);
           puVar5 = (undefined1 *)((int)&local_14 + 1);
           for (iVar7 = 7; iVar7 != 0; iVar7 = iVar7 + -1) {
            *puVar3 = *puVar5;
            puVar3 = puVar3 + 1;
            puVar5 = puVar5 + 1;
           }
           local_14 = uVar2;
           uVar2 = sub_FFF07582(param_1 + 0x27);
           local_14._0_1_ = (char)(uVar2 >> 0x18);
           local_10 = extraout_R2_02;
           if (local_14._0_1_ == '\0') {
            pcVar6 = (char *)((int)&local_14 + 1);
            pcVar4 = (char *)((int)param_2 + 0x1d);
            for (iVar7 = 7; iVar7 != 0; iVar7 = iVar7 + -1) {
             *pcVar4 = *pcVar6;
             pcVar4 = pcVar4 + 1;
             pcVar6 = pcVar6 + 1;
            }
            local_14 = uVar2;
            iVar7 = sub_FFF7B5FB((char *)((int)param_2 + 0x1d),&LAB_fff9822d,7);
            if ((iVar7 == 0) || ((param_2[7] & 0x7f000000) != 0x47000000)) {
             uVar8 = 0;
            }
           }
          }
         }
        }
       }
      }
     }
    }
   }
  }
 }
 return uVar8;
}

/* @@ 0xFFF07836 sub_FFF07836 | 17B | ghidra | callers(2): sub_FFF08AFC, sub_FFF0A7C2 */
undefined4 sub_FFF07836(byte param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((param_1 != 0) && (param_1 < 5)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF07847 sub_FFF07847 | 241B | ghidra | callers(1): sub_FFF0A61C */
void sub_FFF07847(uint param_1)
{
 sub_FFF0785E(param_1 & 0xff,'\x01',0);
 return;
}

/* @@ 0xFFF0784F sub_FFF0784F | 15B | ghidra | callers(0):  */
undefined4 sub_FFF0784F(byte param_1)
{
 byte *pbVar1;
 uint uVar2;
 char cVar3;
 bool bVar4;
 int iVar5;
 char cVar6;
 undefined4 uVar7;
 byte abStack_18 [4];
 undefined1 auStack_14 [4];
 pbVar1 = abStack_18;
 uVar7 = 2;
 cVar6 = '\0';
 if (DAT_0000d5ae != DAT_0000d5ad) {
  cVar6 = DAT_0000d5ae + '\x01';
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  if (cVar6 == '\0') {
   uVar2 = DAT_0000084c;
  }
  else {
   uVar2 = DAT_0000d5c1;
  }
  sub_FFF1AA0A((int)abStack_18,uVar2,5);
 }
 else {
  for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pbVar1 = 0;
   pbVar1 = pbVar1 + 1;
  }
 }
 sub_FFF1ABEE(auStack_14,&DAT_000089c5,(uint)param_1);
 uVar2 = sub_FFF07324(abStack_18);
 if (uVar2 != 0) {
  if (cVar6 == '\0') {
   uVar2 = sub_FFF3F446(uVar2);
  }
  if (((uVar2 != 0) && (DAT_0000bf33 == '\0')) && (cVar3 = sub_FFF435AA(), cVar3 == '\0')) {
   if ((cVar6 == '\0') && (bVar4 = sub_FFF05884(), bVar4)) {
    sub_FFF3E934();
    sub_FFF3EA12();
   }
   DAT_0000d5c1 = uVar2;
   sub_FFF3EEC4();
   sub_FFF3A18B();
   sub_FFF423A3();
   uVar7 = 0;
  }
 }
 return uVar7;
}

/* @@ 0xFFF0785E sub_FFF0785E | 218B | ghidra | callers(0):  */
undefined4 sub_FFF0785E(uint param_1,char param_2,int param_3)
{
 byte *pbVar1;
 uint uVar2;
 char cVar4;
 bool bVar5;
 int iVar3;
 char cVar6;
 undefined4 uVar7;
 byte abStack_18 [4];
 undefined1 auStack_14 [4];
 pbVar1 = abStack_18;
 uVar7 = 2;
 cVar6 = '\0';
 if (DAT_0000d5ae != DAT_0000d5ad) {
  cVar6 = DAT_0000d5ae + '\x01';
 }
 if (param_2 == '\0') {
  if (cVar6 == '\0') {
   uVar2 = DAT_0000084c;
  }
  else {
   uVar2 = DAT_0000d5c1;
  }
  sub_FFF1AA0A((int)abStack_18,uVar2,5);
 }
 else {
  for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
   *pbVar1 = 0;
   pbVar1 = pbVar1 + 1;
  }
 }
 sub_FFF1ABEE(auStack_14,&DAT_000089c5,param_1 & 0xff);
 uVar2 = sub_FFF07324(abStack_18);
 if (uVar2 != 0) {
  if (cVar6 == '\0') {
   uVar2 = sub_FFF3F446(uVar2);
  }
  if (((uVar2 != 0) && (DAT_0000bf33 == '\0')) && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) {
   if ((cVar6 == '\0') && (bVar5 = sub_FFF05884(), bVar5)) {
    sub_FFF3E934();
    sub_FFF3EA12();
   }
   DAT_0000d5c1 = uVar2;
   sub_FFF3EEC4();
   if ((param_3 != 2) ||
    (((DAT_0000c101 & 0x80) != 0 && (iVar3 = sub_FFF3A8FA(DAT_0000d5ae), iVar3 != 0)))) {
    sub_FFF3A18B();
   }
   sub_FFF423A3();
   uVar7 = 0;
  }
 }
 return uVar7;
}

/* @@ 0xFFF07938 sub_FFF07938 | 514B | ghidra | callers(1): sub_FFF0A686 */
void sub_FFF07938(char param_1)
{
 sub_FFF07949(param_1,'\x01',0,0);
 return;
}

/* @@ 0xFFF07941 sub_FFF07941 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF07941(char param_1)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 byte bVar5;
 char cVar6;
 bool bVar7;
 uint uVar8;
 undefined4 uVar9;
 char cVar10;
 cVar10 = '\0';
 uVar9 = 2;
 bVar2 = false;
 if (DAT_0000d5ae != DAT_0000d5ad) {
  cVar10 = DAT_0000d5ae + '\x01';
 }
 uVar8 = 0;
 uVar4 = (uint)DAT_000089c5;
 bVar7 = false;
 if (param_1 == '\x02') {
  uVar8 = (uint)DAT_000089c6;
  if ((uVar4 == 5) && (uVar8 == 0)) {
   bVar2 = true;
   uVar4 = 0;
   if (((DAT_0000d3be & 0x80) == 0) && (9999999 < DAT_0000d5c1)) {
    uVar4 = 1;
   }
  }
  else {
   bVar7 = true;
  }
 }
 iVar3 = sub_FFF1AABF((byte)uVar4);
 bVar1 = false;
 if (((iVar3 != 0) && (uVar4 = sub_FFF1A958(uVar4), uVar4 < 0x12)) &&
  (uVar4 = (uint)*(byte *)((int)&PTR_DAT_fff98151 + uVar4), uVar4 != 0xff)) {
  if (bVar7) {
   iVar3 = sub_FFF1AABF((byte)uVar8);
   if ((iVar3 == 0) ||
    (((uVar4 != 9 || (uVar8 != 1)) && ((uVar4 == 9 || ((uVar8 == 0 || (3 < uVar8))))))))
   goto LAB_fff07a33;
   uVar8 = uVar8 - 1;
  }
  else {
   bVar5 = sub_FFF20503(uVar4,'\0',cVar10);
   uVar8 = (uint)bVar5;
  }
  bVar1 = true;
 }
LAB_fff07a33:
 if ((DAT_0000bf33 != '\0') && (uVar4 != 8)) {
  bVar1 = false;
 }
 if ((((cVar10 == '\0') && ((DAT_0000d5a8 & 0x80) != 0)) &&
   (cVar6 = sub_FFF1D6DD(), cVar6 == '\x05')) && (uVar4 != 8)) {
  bVar1 = false;
 }
 cVar6 = sub_FFF435AA();
 if ((cVar6 == '\0') && (bVar1)) {
  if (cVar10 == '\0') {
   bVar7 = sub_FFF05884();
   if (bVar7) {
    sub_FFF3E934();
    sub_FFF3EA12();
   }
  }
  else {
   sub_FFF3ED23(1);
  }
  sub_FFF205B8(cVar10);
  DAT_0000d5c5 = (byte)uVar4 & 0xf | (byte)((uVar8 & 0xf) << 4);
  DAT_0000d5c6 = DAT_0000d5c6 & 0x7f;
  if ((DAT_0000d3be & 0x80) == 0) {
   sub_FFF205B8(cVar10);
   sub_FFF3EED3();
  }
  else {
   DAT_0000d3be = DAT_0000d3be & 0x7f;
   sub_FFF299C5(&DAT_0000af1f);
   DAT_0000d5c1 = DAT_0000af20;
   if (((bVar2) && (uVar4 == 0)) && (9999999 < DAT_0000af20)) {
    DAT_0000d5c5 = (byte)((uVar8 & 0xf) << 4) | 1;
   }
   sub_FFF205B8(cVar10);
   DAT_0000d3be = DAT_0000d3be | 0x80;
   sub_FFF3EEE5();
  }
  if (cVar10 != '\0') {
   sub_FFF3ED23(0);
  }
  sub_FFF3C4FD();
  sub_FFF3C50C();
  uVar9 = 0;
 }
 return uVar9;
}

/* @@ 0xFFF07949 sub_FFF07949 | 497B | ghidra | callers(0):  */
undefined4 sub_FFF07949(char param_1,char param_2,byte param_3,int param_4)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 bool bVar5;
 byte bVar6;
 char cVar7;
 bool bVar8;
 uint uVar9;
 undefined4 uVar10;
 char cVar11;
 cVar11 = '\0';
 uVar10 = 2;
 bVar2 = false;
 if (DAT_0000d5ae != DAT_0000d5ad) {
  cVar11 = DAT_0000d5ae + '\x01';
 }
 uVar9 = 0;
 uVar4 = (uint)DAT_000089c5;
 bVar8 = false;
 if (param_1 == '\x02') {
  uVar9 = (uint)DAT_000089c6;
  if (((param_4 == 2) || (uVar4 != 5)) || (uVar9 != 0)) {
   bVar8 = true;
  }
  else {
   bVar2 = true;
   uVar4 = 0;
   if (((DAT_0000d3be & 0x80) == 0) && (9999999 < DAT_0000d5c1)) {
    uVar4 = 1;
   }
  }
 }
 iVar3 = sub_FFF1AABF((byte)uVar4);
 bVar1 = false;
 if ((((iVar3 != 0) && (uVar4 = sub_FFF1A958(uVar4), uVar4 < 0x12)) &&
   ((uVar4 = (uint)*(byte *)((int)&PTR_DAT_fff98151 + uVar4), uVar4 != 0xff && (param_3 < 2))))
  && ((param_3 == 0 || (bVar5 = sub_FFF0E4BE(uVar4), bVar5)))) {
  if (bVar8) {
   iVar3 = sub_FFF1AABF((byte)uVar9);
   if (iVar3 == 0) goto LAB_fff07a33;
   if (param_2 != '\0') {
    iVar3 = (uint)(3 < uVar9) * 3 + (3 >= uVar9) * uVar9;
    uVar9 = (uint)(iVar3 == 0) + (uint)(iVar3 != 0) * iVar3;
   }
   if ((uVar4 == 9) && (uVar9 = uVar9 & 0xff, uVar9 == 1)) {
    uVar9 = 1;
   }
   else if (((uVar4 == 9) || (uVar9 = uVar9 & 0xff, uVar9 == 0)) || (3 < uVar9))
   goto LAB_fff07a33;
   uVar9 = uVar9 - 1;
  }
  else {
   uVar9 = 0;
   if (param_2 == '\0') {
    bVar6 = sub_FFF20503(uVar4,param_3,cVar11);
    uVar9 = (uint)bVar6;
   }
  }
  bVar1 = true;
 }
LAB_fff07a33:
 if ((DAT_0000bf33 != '\0') && (uVar4 != 8)) {
  bVar1 = false;
 }
 if (((cVar11 == '\0') && ((DAT_0000d5a8 & 0x80) != 0)) &&
  ((cVar7 = sub_FFF1D6DD(), cVar7 == '\x05' && (uVar4 != 8)))) {
  bVar1 = false;
 }
 cVar7 = sub_FFF435AA();
 if ((cVar7 == '\0') && (bVar1)) {
  if (cVar11 == '\0') {
   bVar8 = sub_FFF05884();
   if (bVar8) {
    sub_FFF3E934();
    sub_FFF3EA12();
   }
  }
  else {
   sub_FFF3ED23(1);
  }
  sub_FFF205B8(cVar11);
  DAT_0000d5c5 = (byte)uVar4 & 0xf | (byte)((uVar9 & 0xf) << 4);
  if ((param_3 & 1) == 0) {
   DAT_0000d5c6 = DAT_0000d5c6 & 0x7f;
  }
  else {
   DAT_0000d5c6 = DAT_0000d5c6 | 0x80;
  }
  if ((DAT_0000d3be & 0x80) == 0) {
   sub_FFF205B8(cVar11);
   sub_FFF3EED3();
  }
  else {
   DAT_0000d3be = DAT_0000d3be & 0x7f;
   sub_FFF299C5(&DAT_0000af1f);
   DAT_0000d5c1 = DAT_0000af20;
   if (((bVar2) && (uVar4 == 0)) && (9999999 < DAT_0000af20)) {
    DAT_0000d5c5 = (byte)((uVar9 & 0xf) << 4) | 1;
   }
   sub_FFF205B8(cVar11);
   DAT_0000d3be = DAT_0000d3be | 0x80;
   sub_FFF3EEE5();
  }
  if (cVar11 != '\0') {
   sub_FFF3ED23(0);
  }
  sub_FFF3C4FD();
  sub_FFF3C50C();
  uVar10 = 0;
 }
 return uVar10;
}

/* @@ 0xFFF07B3A sub_FFF07B3A | 216B | ghidra | callers(0):  */
undefined4 sub_FFF07B3A(void)
{
 char cVar1;
 char cVar2;
 bool bVar3;
 cVar1 = sub_FFF435AA();
 if ((cVar1 == '\0') && (DAT_0000bf33 == '\0')) {
  cVar1 = (DAT_0000d408 & 0x20) != 0;
 }
 else {
  cVar1 = -1;
 }
 if (((DAT_0000d5a8 & 0x80) != 0) && (DAT_0000bf33 != '\0')) {
  return 2;
 }
 if (((DAT_0000d5a8 & 0x80) != 0) && (cVar2 = sub_FFF1D6DD(), cVar2 == '\x05')) {
  if ((DAT_0000d408 & 0x80) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x40) != 0) {
   return 2;
  }
  if (((DAT_0000d408 & 0x20) != 0) != (bool)cVar1) {
   return 2;
  }
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 == '\0') {
  if (DAT_0000bf33 == '\0') goto LAB_fff07be4;
 }
 else {
  sub_FFF435B5();
 }
 sub_FFF3EFFB('\0');
 sub_FFF2AB96('\0');
 if (cVar1 == -1) {
  cVar1 = (DAT_0000d408 & 0x20) != 0;
 }
LAB_fff07be4:
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 sub_FFF2AC55(0,cVar1);
 sub_FFF3A18B();
 sub_FFF368A8();
 sub_FFF3C4FD();
 sub_FFF3C50C();
 return 0;
}

/* @@ 0xFFF07B61 sub_FFF07B61 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF07B61(void)
{
 char cVar1;
 bool bVar2;
 if (((DAT_0000d5a8 & 0x80) != 0) && (DAT_0000bf33 != '\0')) {
  return 2;
 }
 if (((DAT_0000d5a8 & 0x80) != 0) && (cVar1 = sub_FFF1D6DD(), cVar1 == '\x05')) {
  if ((DAT_0000d408 & 0x80) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x40) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x20) != 0) {
   return 2;
  }
 }
 cVar1 = sub_FFF435AA();
 if (cVar1 == '\0') {
  if (DAT_0000bf33 == '\0') goto LAB_fff07be4;
 }
 else {
  sub_FFF435B5();
 }
 sub_FFF3EFFB('\0');
 sub_FFF2AB96('\0');
LAB_fff07be4:
 bVar2 = sub_FFF05884();
 if (bVar2) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 sub_FFF2AC55(0,'\0');
 sub_FFF3A18B();
 sub_FFF368A8();
 sub_FFF3C4FD();
 sub_FFF3C50C();
 return 0;
}

/* @@ 0xFFF07B64 sub_FFF07B64 | 174B | ghidra | callers(0):  */
undefined4 sub_FFF07B64(void)
{
 char cVar1;
 bool bVar2;
 if (((DAT_0000d5a8 & 0x80) != 0) && (DAT_0000bf33 != '\0')) {
  return 2;
 }
 if (((DAT_0000d5a8 & 0x80) != 0) && (cVar1 = sub_FFF1D6DD(), cVar1 == '\x05')) {
  if ((DAT_0000d408 & 0x80) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x40) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x20) == 0) {
   return 2;
  }
 }
 cVar1 = sub_FFF435AA();
 if (cVar1 == '\0') {
  if (DAT_0000bf33 == '\0') goto LAB_fff07be4;
 }
 else {
  sub_FFF435B5();
 }
 sub_FFF3EFFB('\0');
 sub_FFF2AB96('\0');
LAB_fff07be4:
 bVar2 = sub_FFF05884();
 if (bVar2) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 sub_FFF2AC55(0,'\x01');
 sub_FFF3A18B();
 sub_FFF368A8();
 sub_FFF3C4FD();
 sub_FFF3C50C();
 return 0;
}

/* @@ 0xFFF07C12 sub_FFF07C12 | 94B | ghidra | callers(0):  */
undefined4 sub_FFF07C12(void)
{
 bool bVar2;
 char cVar3;
 int iVar1;
 bVar2 = sub_FFF0589B();
 if (bVar2) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  bVar2 = sub_FFF3A18B();
  if ((!bVar2) && (bVar2 = sub_FFF423A3(), !bVar2)) {
   if (DAT_0000bf33 != '\0') {
    return 2;
   }
   cVar3 = sub_FFF435AA();
   if (cVar3 != '\0') {
    return 2;
   }
   sub_FFF3E934();
   DAT_0000d5ae = DAT_0000d5ae == '\0';
   iVar1 = sub_FFF3EBF0();
   if (iVar1 == 0) {
    return 0;
   }
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF07C70 sub_FFF07C70 | 68B | ghidra | callers(0):  */
undefined4 sub_FFF07C70(void)
{
 char cVar2;
 bool bVar3;
 int iVar1;
 undefined4 uVar4;
 uVar4 = 2;
 if ((DAT_0000bf33 == '\0') && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) {
  bVar3 = sub_FFF0589B();
  if (bVar3) {
   sub_FFF3E934();
   sub_FFF3EA12();
  }
  iVar1 = sub_FFF3EB9F();
  if (iVar1 == 0) {
   sub_FFF3A18B();
   sub_FFF3C4FD();
   sub_FFF3C50C();
   uVar4 = 0;
  }
 }
 return uVar4;
}

/* @@ 0xFFF07CB4 sub_FFF07CB4 | 346B | ghidra | callers(0):  */
undefined4 sub_FFF07CB4(char param_1)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 ushort auStack_c [2];
 bVar2 = sub_FFF36DC8();
 if (bVar2 == 1) {
  sub_FFF368A8();
  return 1;
 }
 bVar4 = (DAT_0000d5a8 & 0x80) != 0;
 if (param_1 == '\0') {
  if ((bVar4) && (DAT_0000bf33 != '\0')) {
   return 2;
  }
  if ((bVar4) && (cVar3 = sub_FFF1D6DD(), cVar3 == '\x05')) {
   return 2;
  }
  cVar3 = sub_FFF435AA();
  if (cVar3 == '\0') {
   if (DAT_0000bf33 != '\0') goto LAB_fff07d11;
  }
  else {
   sub_FFF435B5();
LAB_fff07d11:
   sub_FFF3EFFB('\0');
   sub_FFF2AB96('\0');
  }
  bVar4 = sub_FFF05884();
  if (bVar4) {
   sub_FFF3E934();
   sub_FFF3EA12();
  }
  sub_FFF2AC55(1,(DAT_0000d408 & 0x20) != 0);
  sub_FFF3A18B();
  sub_FFF368A8();
  goto LAB_fff07dff;
 }
 if ((bVar4) && (DAT_0000bf33 != '\0')) {
  return 2;
 }
 if ((bVar4) && (cVar3 = sub_FFF1D6DD(), cVar3 == '\x05')) {
  if ((DAT_0000d408 & 0x40) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x80) != 0) {
   return 2;
  }
 }
 sub_FFF0735C((undefined1 *)auStack_c,&DAT_000089c5,param_1);
 uVar1 = sub_FFF0738E(auStack_c);
 if (uVar1 == 0) {
  return 2;
 }
 if (((DAT_0000d408 & 0x40) != 0) && (bVar4 = sub_FFF05884(), bVar4)) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 sub_FFF3C4DD();
 cVar3 = sub_FFF435AA();
 if (cVar3 == '\0') {
  if (DAT_0000bf33 != '\0') goto LAB_fff07dcc;
  if ((DAT_0000d408 & 0x80) != 0) goto LAB_fff07dd8;
 }
 else {
  sub_FFF435B5();
LAB_fff07dcc:
  sub_FFF3EFFB('\0');
  sub_FFF2AB96('\0');
LAB_fff07dd8:
  sub_FFF2AC55((DAT_0000d408 & 0x40) != 0,(DAT_0000d408 & 0x20) != 0);
  sub_FFF3C4FD();
  sub_FFF3C50C();
 }
 sub_FFF2ACDD((byte)uVar1);
 if ((DAT_0000d408 & 0x40) == 0) {
  return 0;
 }
 sub_FFF3A18B();
LAB_fff07dff:
 sub_FFF3C4FD();
 sub_FFF3C50C();
 return 0;
}

/* @@ 0xFFF07E0E sub_FFF07E0E | 233B | ghidra | callers(0):  */
undefined4 sub_FFF07E0E(char param_1)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 char cVar4;
 ushort auStack_c [2];
 bVar2 = sub_FFF36DC8();
 if (bVar2 == 1) {
  sub_FFF368A8();
  return 1;
 }
 if (((DAT_0000d5a8 & 0x80) != 0) && (DAT_0000bf33 != '\0')) {
  return 2;
 }
 if (((DAT_0000d5a8 & 0x80) != 0) && (cVar4 = sub_FFF1D6DD(), cVar4 == '\x05')) {
  if ((DAT_0000d408 & 0x40) != 0) {
   return 2;
  }
  if ((DAT_0000d408 & 0x80) != 0) {
   return 2;
  }
 }
 sub_FFF0735C((undefined1 *)auStack_c,&DAT_000089c6,param_1);
 uVar1 = sub_FFF073B4(auStack_c);
 if (uVar1 == 0) {
  return 2;
 }
 if (((DAT_0000d408 & 0x40) != 0) && (bVar3 = sub_FFF05884(), bVar3)) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 sub_FFF3C4DD();
 cVar4 = sub_FFF435AA();
 if (cVar4 == '\0') {
  if (DAT_0000bf33 != '\0') goto LAB_fff07eb3;
  if ((DAT_0000d408 & 0x80) == 0) goto LAB_fff07ed7;
 }
 else {
  sub_FFF435B5();
LAB_fff07eb3:
  sub_FFF3EFFB('\0');
  sub_FFF2AB96('\0');
 }
 sub_FFF2AC55((DAT_0000d408 & 0x40) != 0,(DAT_0000d408 & 0x20) != 0);
 sub_FFF3C4FD();
 sub_FFF3C50C();
LAB_fff07ed7:
 sub_FFF2AD84((char)uVar1 + -1);
 if ((DAT_0000d408 & 0x40) != 0) {
  sub_FFF3A18B();
  sub_FFF3C4FD();
  sub_FFF3C50C();
 }
 return 0;
}

/* @@ 0xFFF07EF7 sub_FFF07EF7 | 85B | ghidra | callers(0):  */
undefined4 sub_FFF07EF7(void)
{
 int iVar1;
 char cVar3;
 undefined4 uVar2;
 undefined4 uVar4;
 iVar1 = sub_FFF0801F();
 uVar4 = 2;
 if (iVar1 == 0) {
  if ((DAT_0000bf33 == '\0') && (cVar3 = sub_FFF435AA(), cVar3 == '\0')) {
   uVar2 = sub_FFF22226();
   iVar1 = sub_FFF2A711(uVar2,'\0');
   if (iVar1 == 0) {
    sub_FFF3C4DD();
    sub_FFF3C4FD();
    sub_FFF3C50C();
    sub_FFF3C51B();
    sub_FFF3C566();
    sub_FFF3C582();
    sub_FFF3C5A8();
    uVar4 = 0;
   }
  }
 }
 else {
  uVar4 = 1;
 }
 return uVar4;
}

/* @@ 0xFFF07F4C sub_FFF07F4C | 96B | ghidra | callers(0):  */
undefined4 sub_FFF07F4C(void)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 undefined4 uVar4;
 iVar1 = sub_FFF0801F();
 uVar4 = 2;
 if (iVar1 == 0) {
  if (((DAT_0000bf33 == '\0') && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) &&
   (((DAT_0000d5a8 & 0x80) == 0 ||
    (((cVar2 = sub_FFF1D6DD(), cVar2 != '\x05' || ((DAT_0000d408 & 0x40) != 0)) ||
    ((DAT_0000d408 & 0x80) != 0)))))) {
   sub_FFF22226();
   bVar3 = sub_FFF2A9CC();
   if (!bVar3) {
    sub_FFF3C4FD();
    sub_FFF3C50C();
    uVar4 = 0;
   }
  }
 }
 else {
  uVar4 = 1;
 }
 return uVar4;
}

/* @@ 0xFFF07FAC sub_FFF07FAC | 115B | ghidra | callers(0):  */
undefined4 sub_FFF07FAC(void)
{
 byte bVar3;
 int iVar1;
 char cVar4;
 undefined4 uVar2;
 bVar3 = sub_FFF36DC8();
 if (bVar3 == 0) {
  iVar1 = sub_FFF0801F();
  if (iVar1 == 0) {
   if (DAT_0000bf33 != '\0') {
    return 2;
   }
   cVar4 = sub_FFF435AA();
   if (cVar4 != '\0') {
    return 2;
   }
   if (((((DAT_0000d5a8 & 0x80) != 0) && (cVar4 = sub_FFF1D6DD(), cVar4 == '\x05')) &&
     ((DAT_0000d408 & 0x40) != 0)) && ((DAT_0000d408 & 0x80) == 0)) {
    return 2;
   }
   uVar2 = sub_FFF22226();
   iVar1 = sub_FFF2A950((char)uVar2,'\0');
   if (iVar1 == 0) {
    sub_FFF3C4DD();
    sub_FFF3C4FD();
    sub_FFF3C50C();
    return 0;
   }
   return 2;
  }
 }
 else {
  sub_FFF368A8();
 }
 return 1;
}

/* @@ 0xFFF0801F sub_FFF0801F | 39B | ghidra | callers(3): sub_FFF07EF7, sub_FFF07F4C, sub_FFF07FAC */
undefined4 sub_FFF0801F(void)
{
 bool bVar1;
 bVar1 = sub_FFF05884();
 if (bVar1) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  bVar1 = sub_FFF3A18B();
  if ((!bVar1) && (bVar1 = sub_FFF423A3(), !bVar1)) {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF08046 sub_FFF08046 | 134B | ghidra | callers(0):  */
undefined4 sub_FFF08046(uint param_1)
{
 char cVar4;
 int iVar1;
 uint uVar2;
 uint uVar3;
 undefined4 uVar5;
 byte abStack_10 [3];
 undefined1 auStack_d [5];
 uVar5 = 2;
 if (((DAT_0000bf33 == '\0') && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) &&
  ((DAT_0000d3be & 0x80) == 0)) {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF1AA0A((int)abStack_10,DAT_0000d5cb,5);
  sub_FFF1ABEE(auStack_d,&DAT_000089c5,param_1 & 0xff);
  iVar1 = sub_FFF1AAD3(abStack_10,5);
  if (iVar1 != 0) {
   uVar2 = sub_FFF1A9AD(abStack_10);
   uVar3 = sub_FFF3F409('\0');
   if (uVar2 <= uVar3) {
    DAT_0000d5cb = uVar2;
    sub_FFF2D01A(2);
    sub_FFF3C5A8();
    uVar5 = 0;
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF080CC sub_FFF080CC | 11B | ghidra | callers(0):  */
undefined4 sub_FFF080CC(void)
{
 sub_FFF3A18B();
 sub_FFF368A8();
 return 0;
}

/* @@ 0xFFF080D7 sub_FFF080D7 | 130B | ghidra | callers(0):  */
undefined4 sub_FFF080D7(void)
{
 byte bVar1;
 uint uVar2;
 char cVar3;
 bool bVar4;
 uVar2 = 1;
 if ((DAT_0000d408 & 0x40) != 0) {
  uVar2 = 2;
 }
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar3 = sub_FFF435AA();
 if (cVar3 != '\0') {
  return 2;
 }
 bVar4 = sub_FFF05884();
 if (bVar4) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(uVar2,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080E7 sub_FFF080E7 | 4B | ghidra | callers(0):  */
undefined4 sub_FFF080E7(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(1,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080EB sub_FFF080EB | 4B | ghidra | callers(0):  */
undefined4 sub_FFF080EB(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(0,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080EF sub_FFF080EF | 4B | ghidra | callers(0):  */
undefined4 sub_FFF080EF(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(5,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080F3 sub_FFF080F3 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF080F3(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(4,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080F6 sub_FFF080F6 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF080F6(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(2,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080F9 sub_FFF080F9 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF080F9(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(6,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF080FC sub_FFF080FC | 93B | ghidra | callers(0):  */
undefined4 sub_FFF080FC(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = DAT_0000c101 & 0x80;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  return 2;
 }
 bVar3 = sub_FFF05884();
 if (bVar3) {
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 else {
  sub_FFF39FB2(10,'\x01');
  if ((DAT_0000c101 & 0x80) != 0) {
   return 0;
  }
  if (bVar1 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF08159 sub_FFF08159 | 53B | ghidra | callers(0):  */
undefined4 sub_FFF08159(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if ((0xa0 < DAT_000089c5) && (DAT_000089c5 < 0xa8)) {
  DAT_0000c100 = DAT_0000c100 & 0x1f | ((DAT_000089c5 & 0xf) - 1) * ' ';
  sub_FFF39EB9();
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0818E sub_FFF0818E | 66B | ghidra | callers(0):  */
undefined4 sub_FFF0818E(void)
{
 bool bVar3;
 char cVar4;
 undefined4 uVar1;
 int iVar2;
 undefined4 uVar5;
 bVar3 = sub_FFF3A18B();
 uVar5 = 2;
 if (bVar3) {
  uVar5 = 1;
 }
 else if ((DAT_0000bf33 == '\0') && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) {
  uVar1 = sub_FFF22226();
  iVar2 = sub_FFF2AAC9((char)uVar1,0,'\0');
  if (iVar2 == 0) {
   uVar5 = 0;
  }
 }
 return uVar5;
}

/* @@ 0xFFF08191 sub_FFF08191 | 63B | ghidra | callers(0):  */
undefined4 sub_FFF08191(void)
{
 bool bVar3;
 char cVar4;
 undefined4 uVar1;
 int iVar2;
 undefined4 uVar5;
 bVar3 = sub_FFF3A18B();
 uVar5 = 2;
 if (bVar3) {
  uVar5 = 1;
 }
 else if ((DAT_0000bf33 == '\0') && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) {
  uVar1 = sub_FFF22226();
  iVar2 = sub_FFF2AAC9((char)uVar1,1,'\0');
  if (iVar2 == 0) {
   uVar5 = 0;
  }
 }
 return uVar5;
}

/* @@ 0xFFF081D0 sub_FFF081D0 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF081D0(void)
{
 DAT_0000c3f3 = 0;
 sub_FFF2BE08(0xc4);
 return 0;
}

/* @@ 0xFFF081D3 sub_FFF081D3 | 22B | ghidra | callers(0):  */
undefined4 sub_FFF081D3(void)
{
 DAT_0000c3f3 = 1;
 sub_FFF2BE08(0xc4);
 return 0;
}

/* @@ 0xFFF081E9 sub_FFF081E9 | 91B | ghidra | callers(0):  */
undefined4 sub_FFF081E9(void)
{
 char cVar1;
 char cVar2;
 undefined4 uVar3;
 cVar1 = DAT_000089c5;
 uVar3 = 2;
 if ((((DAT_0000d3be & 0x80) == 0) &&
   ((((DAT_0000d5a8 & 0x80) == 0 || (cVar2 = sub_FFF1D6DD(), cVar2 != '\x05')) ||
   (((DAT_0000d3be & 0x40) != 0) == (bool)cVar1)))) &&
  (((DAT_0000bf33 == '\0' && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) &&
   (sub_FFF3EC46(cVar1), ((DAT_0000d3be & 0x40) != 0) == (bool)cVar1)))) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF08244 sub_FFF08244 | 163B | ghidra | callers(0):  */
undefined4 sub_FFF08244(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar3 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_0000d5ad == '\0')) &&
   (((DAT_0000d5a8 & 0x80) == 0 ||
   ((cVar2 = sub_FFF1D6DD(), cVar2 != '\x05' || ((DAT_0000d3c4 & 7) >> 1 == 0)))))) &&
  ((DAT_0000bf33 == '\0' && (cVar2 = sub_FFF435AA(), cVar2 == '\0')))) {
  uVar1 = (uint)DAT_0000d5c6;
  sub_FFF3EC46('\0');
  sub_FFF3E934();
  sub_FFF3EA12();
  DAT_0000d5c6 = DAT_0000d5c6 & 0xf9;
  sub_FFF3EEF8();
  if ((uVar1 & 7) >> 1 != 0) {
   sub_FFF06EFF();
  }
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF08247 sub_FFF08247 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF08247(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar3 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_0000d5ad == '\0')) &&
   (((DAT_0000d5a8 & 0x80) == 0 ||
   ((cVar2 = sub_FFF1D6DD(), cVar2 != '\x05' || ((DAT_0000d3c4 & 7) >> 1 == 1)))))) &&
  ((DAT_0000bf33 == '\0' && (cVar2 = sub_FFF435AA(), cVar2 == '\0')))) {
  uVar1 = (uint)DAT_0000d5c6;
  sub_FFF3EC46('\0');
  sub_FFF3E934();
  sub_FFF3EA12();
  DAT_0000d5c6 = DAT_0000d5c6 & 0xf9 | 2;
  sub_FFF3EEF8();
  if ((uVar1 & 7) >> 1 != 1) {
   sub_FFF06EFF();
  }
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF0824A sub_FFF0824A | 157B | ghidra | callers(0):  */
undefined4 sub_FFF0824A(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar3 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_0000d5ad == '\0')) &&
   (((DAT_0000d5a8 & 0x80) == 0 ||
   ((cVar2 = sub_FFF1D6DD(), cVar2 != '\x05' || ((DAT_0000d3c4 & 7) >> 1 == 2)))))) &&
  ((DAT_0000bf33 == '\0' && (cVar2 = sub_FFF435AA(), cVar2 == '\0')))) {
  uVar1 = (uint)DAT_0000d5c6;
  sub_FFF3EC46('\0');
  sub_FFF3E934();
  sub_FFF3EA12();
  DAT_0000d5c6 = DAT_0000d5c6 & 0xf9 | 4;
  sub_FFF3EEF8();
  if ((uVar1 & 7) >> 1 != 2) {
   sub_FFF06EFF();
  }
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF082E7 sub_FFF082E7 | 29B | ghidra | callers(9): sub_FFF0832A, sub_FFF08BBB, sub_FFF08C33, sub_FFF0911D, sub_FFF09CC7 */
uint sub_FFF082E7(byte param_1)
{
 int iVar1;
 uint uVar2;
 iVar1 = sub_FFF1AABF(param_1);
 uVar2 = 0xff;
 if (iVar1 != 0) {
  uVar2 = sub_FFF1A958((uint)param_1);
 }
 return uVar2;
}

/* @@ 0xFFF08304 sub_FFF08304 | 38B | ghidra | callers(1): sub_FFF09C87 */
int sub_FFF08304(ushort *param_1)
{
 int iVar1;
 int iVar2;
 iVar1 = sub_FFF1AAD3((byte *)param_1,2);
 iVar2 = 0xffff;
 if ((iVar1 != 0) && (iVar1 = sub_FFF1A96B(param_1), iVar1 < 10000)) {
  iVar2 = iVar1;
 }
 return iVar2;
}

/* @@ 0xFFF0832A sub_FFF0832A | 91B | ghidra | callers(0):  */
undefined4 sub_FFF0832A(void)
{
 uint uVar1;
 char cVar3;
 uint uVar2;
 byte bVar4;
 undefined4 uVar5;
 uVar5 = 2;
 uVar1 = sub_FFF082E7(DAT_000089c5);
 if (((DAT_0000bf33 == '\0') && (cVar3 = sub_FFF435AA(), cVar3 == '\0')) && ((int)uVar1 < 0xd)) {
  uVar2 = 0;
  if ((uVar1 != 0) && (uVar2 = 2, uVar1 != 0xc)) {
   bVar4 = sub_FFF1D6DD();
   (&DAT_0000c177)[bVar4] = (char)uVar1 + -1;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   uVar2 = 1;
  }
  sub_FFF20E56(uVar2);
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF08385 sub_FFF08385 | 76B | ghidra | callers(0):  */
undefined4 sub_FFF08385(void)
{
 bool bVar2;
 char cVar3;
 int iVar1;
 undefined4 uVar4;
 bVar2 = sub_FFF3DA51();
 uVar4 = 2;
 if (bVar2) {
  cVar3 = sub_FFF3DBF2();
  if (cVar3 == '\0') goto LAB_fff083ac;
LAB_fff083a0:
  sub_FFF3DA0B();
 }
 else {
  iVar1 = sub_FFF3DA3B();
  if (iVar1 == 0) goto LAB_fff083a0;
 }
 sub_FFF210FB('\0','\0');
LAB_fff083ac:
 bVar2 = sub_FFF3DA51();
 if (bVar2) {
  if (DAT_000089c5 == '\0') {
   sub_FFF3DBA9(0);
   sub_FFF3D0F0();
  }
  uVar4 = 0;
 }
 return uVar4;
}

/* @@ 0xFFF083D1 sub_FFF083D1 | 55B | ghidra | callers(0):  */
undefined4 sub_FFF083D1(void)
{
 bool bVar2;
 char cVar3;
 int iVar1;
 undefined4 uVar4;
 sub_FFF3DBA9(0);
 bVar2 = sub_FFF3DA51();
 uVar4 = 2;
 if (bVar2) {
  cVar3 = sub_FFF3DBF2();
  if (cVar3 == '\0') goto LAB_fff083f6;
 }
 else {
  iVar1 = sub_FFF3DA3B();
  if (iVar1 != 0) goto LAB_fff083f6;
 }
 sub_FFF3DA0B();
LAB_fff083f6:
 sub_FFF3D0F0();
 iVar1 = sub_FFF3DA3B();
 if (iVar1 != 0) {
  uVar4 = 0;
 }
 return uVar4;
}

/* @@ 0xFFF08408 sub_FFF08408 | 59B | ghidra | callers(0):  */
undefined4 sub_FFF08408(void)
{
 char cVar1;
 bool bVar2;
 char *pcVar3;
 uint uVar4;
 undefined4 uVar5;
 uVar5 = 2;
 pcVar3 = "";
 uVar4 = 0;
 do {
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  if (DAT_000089c5 == cVar1) break;
  uVar4 = uVar4 + 1 & 0xff;
 } while (uVar4 < 2);
 bVar2 = sub_FFF3F6A2();
 if ((!bVar2) && (uVar4 < 2)) {
  sub_FFF366E3(uVar4);
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF08443 sub_FFF08443 | 25B | ghidra | callers(0):  */
void sub_FFF08443(undefined1 param_1)
{
 DAT_0000d5bd = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 DAT_0000d616 = DAT_0000d616 & 0xbf;
 return;
}

/* @@ 0xFFF0845C sub_FFF0845C | 21B | ghidra | callers(0):  */
void sub_FFF0845C(undefined1 param_1)
{
 DAT_0000d5be = param_1;
 sub_FFF34F20();
 DAT_0000d616 = DAT_0000d616 & 0xbf;
 return;
}

/* @@ 0xFFF08471 sub_FFF08471 | 23B | ghidra | callers(0):  */
void sub_FFF08471(char param_1)
{
 int iVar1;
 iVar1 = sub_FFF08499(param_1,sub_FFF4356F);
 if (iVar1 == 0) {
  DAT_0000d616 = DAT_0000d616 & 0x7f;
 }
 return;
}

/* @@ 0xFFF08488 sub_FFF08488 | 9B | ghidra | callers(0):  */
void sub_FFF08488(char param_1)
{
 sub_FFF08499(param_1,sub_FFF08443);
 return;
}

/* @@ 0xFFF08491 sub_FFF08491 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF08491(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char cStack_c;
 undefined1 uStack_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (cStack_c == '\0') {
  uVar1 = 0;
  sub_FFF0845C(uStack_b);
  DAT_0000d5a8 = DAT_0000d5a8 | 4;
  DAT_0000b1ec = _DAT_0000b5c4;
 }
 return uVar1;
}

/* @@ 0xFFF08499 sub_FFF08499 | 70B | ghidra | callers(2): sub_FFF08471, sub_FFF08488 */
undefined4 sub_FFF08499(char param_1,undefined *param_2)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char local_c;
 undefined1 local_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (local_c == '\0') {
  uVar1 = 0;
  (*(code *)param_2)(local_b);
  DAT_0000d5a8 = DAT_0000d5a8 | 4;
  DAT_0000b1ec = _DAT_0000b5c4;
 }
 return uVar1;
}

/* @@ 0xFFF084DF sub_FFF084DF | 128B | ghidra | callers(0):  */
undefined4 sub_FFF084DF(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char cStack_c;
 byte bStack_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (cStack_c == '\0') {
  uVar1 = 0;
  sub_FFF43483((uint)bStack_b);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF084E9 sub_FFF084E9 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF084E9(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char cStack_c;
 byte bStack_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (cStack_c == '\0') {
  uVar1 = 0;
  sub_FFF43507(bStack_b);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF084F3 sub_FFF084F3 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF084F3(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char cStack_c;
 char cStack_b;
 if ((DAT_0000d3be & 0x80) != 0) {
  return 2;
 }
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (cStack_c == '\0') {
  uVar1 = 0;
  sub_FFF434CD(cStack_b);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF0850C sub_FFF0850C | 10B | ghidra | callers(0):  */
undefined4 sub_FFF0850C(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char cStack_c;
 byte bStack_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (cStack_c == '\0') {
  uVar1 = 0;
  sub_FFF434B6(bStack_b);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF08516 sub_FFF08516 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF08516(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char cStack_c;
 undefined1 uStack_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (cStack_c == '\0') {
  uVar1 = 0;
  sub_FFF43542(uStack_b);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF0851F sub_FFF0851F | 64B | ghidra | callers(0):  */
undefined4 sub_FFF0851F(char param_1)
{
 undefined4 uVar1;
 ushort auStack_10 [2];
 char local_c;
 undefined1 local_b;
 sub_FFF0735C((undefined1 *)auStack_10,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_10);
 uVar1 = 2;
 if (local_c == '\0') {
  uVar1 = 0;
  sub_FFF434A4(local_b);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF0855F sub_FFF0855F | 174B | ghidra | callers(0):  */
undefined4 sub_FFF0855F(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0,10);
  DAT_0000c413 = (undefined1)uVar1;
  sub_FFF3D0C2(0);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF08567 sub_FFF08567 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF08567(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0x14,0x82);
  DAT_0000c41c = (undefined1)uVar1;
  sub_FFF3D0C2(9);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0856F sub_FFF0856F | 8B | ghidra | callers(0):  */
undefined4 sub_FFF0856F(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0,0xff);
  DAT_0000c414 = (undefined1)uVar1;
  sub_FFF3D0C2(1);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF08577 sub_FFF08577 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF08577(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0,0xff);
  DAT_0000c2b4 = (undefined1)uVar1;
  sub_FFF2BE08(1);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0857F sub_FFF0857F | 8B | ghidra | callers(0):  */
undefined4 sub_FFF0857F(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0,0xff);
  DAT_0000c419 = (undefined1)uVar1;
  sub_FFF3D0C2(6);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF08587 sub_FFF08587 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF08587(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0,0xff);
  DAT_0000c41a = (undefined1)uVar1;
  sub_FFF3D0C2(7);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0858F sub_FFF0858F | 8B | ghidra | callers(0):  */
undefined4 sub_FFF0858F(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (cStack_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)bStack_f,0,0xff);
  DAT_0000c326 = (undefined1)uVar1;
  sub_FFF2BE08(0x6a);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF08597 sub_FFF08597 | 118B | ghidra | callers(0):  */
undefined4 sub_FFF08597(char param_1)
{
 uint uVar1;
 undefined4 uVar2;
 ushort auStack_14 [2];
 char local_10;
 byte local_f;
 sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
 sub_FFF073EA(auStack_14);
 uVar2 = 2;
 if (local_10 == '\0') {
  uVar1 = sub_FFF072F3((uint)local_f,0,0xff);
  DAT_0000c327 = (undefined1)uVar1;
  sub_FFF2BE08(0x6b);
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF0860D sub_FFF0860D | 151B | ghidra | callers(0):  */
undefined4 sub_FFF0860D(char param_1)
{
 undefined4 uVar1;
 ushort auStack_14 [2];
 char cStack_10;
 byte bStack_f;
 uVar1 = 2;
 if (((((DAT_0000d5f1 & 0x80) == 0) &&
   (!(bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) &&
   (DAT_00003462 == '\x01')) && ((DAT_0000d5a9 & 0x40) == 0)) {
  sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
  sub_FFF073EA(auStack_14);
  if (cStack_10 == '\0') {
   sub_FFF1A678(((char)((uint)bStack_f * ((uint)DAT_00003467 * 2 + 1) >> 8) - DAT_00003467) -
         DAT_00003468,0);
   sub_FFF1A79B();
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   uVar1 = 0;
  }
 }
 return uVar1;
}

/* @@ 0xFFF08612 sub_FFF08612 | 146B | ghidra | callers(0):  */
undefined4 sub_FFF08612(char param_1)
{
 undefined4 uVar1;
 ushort auStack_14 [2];
 char local_10;
 byte local_f;
 uVar1 = 2;
 if (((((DAT_0000d5f1 & 0x80) == 0) &&
   (!(bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) &&
   (DAT_00003462 == '\x01')) && ((DAT_0000d5a9 & 0x40) == 0)) {
  sub_FFF0735C((undefined1 *)auStack_14,&DAT_000089c6,param_1);
  sub_FFF073EA(auStack_14);
  if (local_10 == '\0') {
   sub_FFF1A678(((char)((uint)local_f * ((uint)DAT_00003467 * 2 + 1) >> 8) - DAT_00003467) -
         DAT_00003468,1);
   sub_FFF1A79B();
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   uVar1 = 0;
  }
 }
 return uVar1;
}

/* @@ 0xFFF086A4 sub_FFF086A4 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF086A4(void)
{
 uint uVar1;
 byte bVar2;
 bool bVar4;
 int iVar3;
 undefined4 uVar5;
 bVar2 = DAT_000089c6;
 uVar1 = (uint)DAT_000089c6;
 bVar4 = sub_FFF3F6A2();
 uVar5 = 2;
 if ((!bVar4) && (iVar3 = sub_FFF366FC(DAT_0000d5e9), (int)uVar1 <= iVar3)) {
  sub_FFF366B6(bVar2);
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF086D5 sub_FFF086D5 | 69B | ghidra | callers(0):  */
undefined4 sub_FFF086D5(void)
{
 if (((((DAT_0000d5f1 & 0x80) == 0) && (DAT_000089c6 != 0)) && (DAT_000089c6 < 4)) &&
  ((DAT_000089c6 == 1 ||
   ((((DAT_0000d5f2 & 0xf) != 7 && ((DAT_0000d5f2 & 0xf) != 9)) && ((DAT_0000d5f2 & 0xf) != 8))))
  )) {
  sub_FFF1F0E6(DAT_000089c6 - 1);
  return 0;
 }
 return 2;
}

/* @@ 0xFFF0871A sub_FFF0871A | 169B | ghidra | callers(0):  */
undefined4 sub_FFF0871A(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  sub_FFF1EDE8((uint)DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF08723 sub_FFF08723 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF08723(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  sub_FFF1ED2E(DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0872C sub_FFF0872C | 8B | ghidra | callers(0):  */
undefined4 sub_FFF0872C(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  sub_FFF1F1E2((uint)DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF08734 sub_FFF08734 | 68B | ghidra | callers(0):  */
undefined4 sub_FFF08734(char param_1,uint param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = param_2 & 0xffff;
 uVar2 = 2;
 if (DAT_000089c6 < 2) {
  if (param_1 == '\0') {
   *(&PTR_DAT_fff87280)[uVar1 * 8] = DAT_000089c6;
   sub_FFF3D0C2(param_2 & 0xff);
  }
  else {
   *(&PTR_DAT_fff81d1c)[uVar1 * 8] = DAT_000089c6;
   sub_FFF2BE08(uVar1);
  }
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF08778 sub_FFF08778 | 6B | ghidra | callers(0):  */
void sub_FFF08778(void)
{
 sub_FFF08734('\x01',0);
 return;
}

/* @@ 0xFFF0877E sub_FFF0877E | 8B | ghidra | callers(0):  */
undefined4 sub_FFF0877E(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  sub_FFF1F0FD((uint)DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF08786 sub_FFF08786 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF08786(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  sub_FFF1F374((uint)DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0878E sub_FFF0878E | 7B | ghidra | callers(0):  */
void sub_FFF0878E(void)
{
 sub_FFF08734('\x01',0xdc);
 return;
}

/* @@ 0xFFF08795 sub_FFF08795 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF08795(void)
{
 code *pcVar1;
 undefined4 uVar2;
 pcVar1 = sub_FFF20F9F;
 if (DAT_0000c2cc == '\0') {
  pcVar1 = sub_FFF20F77;
 }
 uVar2 = 2;
 if (DAT_000089c6 < 2) {
  (*pcVar1)();
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF087C3 sub_FFF087C3 | 52B | ghidra | callers(0):  */
undefined4 sub_FFF087C3(void)
{
 undefined4 uVar1;
 char cVar2;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  cVar2 = '\x01';
  if ((DAT_000089c6 == 0) && (cVar2 = DAT_0000c0d8, DAT_0000c0d8 == '\x01')) {
   cVar2 = '\0';
  }
  sub_FFF2148C(cVar2);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF087C6 sub_FFF087C6 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF087C6(void)
{
 undefined4 uVar1;
 char cVar2;
 uVar1 = 2;
 if (DAT_000089c6 < 2) {
  cVar2 = '\x02';
  if ((DAT_000089c6 == 0) && (cVar2 = DAT_0000c0d8, DAT_0000c0d8 == '\x02')) {
   cVar2 = '\0';
  }
  sub_FFF2148C(cVar2);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF087F7 sub_FFF087F7 | 110B | ghidra | callers(0):  */
undefined4 sub_FFF087F7(void)
{
 byte bVar1;
 char cVar2;
 uint uVar3;
 uint uVar4;
 undefined4 uVar5;
 bVar1 = DAT_000089c6;
 uVar5 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_000089c6 < 2)) && (DAT_0000bf33 == '\0')) &&
  (cVar2 = sub_FFF435AA(), cVar2 == '\0')) {
  uVar3 = 1;
  uVar4 = (DAT_0000d5c6 & 0x7f) >> 5;
  if ((bVar1 == 0) && (uVar3 = uVar4, uVar4 == 1)) {
   uVar3 = 0;
  }
  DAT_0000d5c6 = DAT_0000d5c6 & 0x9f | (byte)(uVar3 << 5);
  sub_FFF3EEF8();
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF087FA sub_FFF087FA | 3B | ghidra | callers(0):  */
undefined4 sub_FFF087FA(void)
{
 byte bVar1;
 char cVar2;
 uint uVar3;
 uint uVar4;
 undefined4 uVar5;
 bVar1 = DAT_000089c6;
 uVar5 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_000089c6 < 2)) && (DAT_0000bf33 == '\0')) &&
  (cVar2 = sub_FFF435AA(), cVar2 == '\0')) {
  uVar3 = 2;
  uVar4 = (DAT_0000d5c6 & 0x7f) >> 5;
  if ((bVar1 == 0) && (uVar3 = uVar4, uVar4 == 2)) {
   uVar3 = 0;
  }
  DAT_0000d5c6 = DAT_0000d5c6 & 0x9f | (byte)(uVar3 << 5);
  sub_FFF3EEF8();
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF087FD sub_FFF087FD | 104B | ghidra | callers(0):  */
undefined4 sub_FFF087FD(void)
{
 byte bVar1;
 char cVar2;
 uint uVar3;
 uint uVar4;
 undefined4 uVar5;
 bVar1 = DAT_000089c6;
 uVar5 = 2;
 if (((((DAT_0000d3be & 0x80) == 0) && (DAT_000089c6 < 2)) && (DAT_0000bf33 == '\0')) &&
  (cVar2 = sub_FFF435AA(), cVar2 == '\0')) {
  uVar3 = 3;
  uVar4 = (DAT_0000d5c6 & 0x7f) >> 5;
  if ((bVar1 == 0) && (uVar3 = uVar4, uVar4 == 3)) {
   uVar3 = 0;
  }
  DAT_0000d5c6 = DAT_0000d5c6 & 0x9f | (byte)(uVar3 << 5);
  sub_FFF3EEF8();
  uVar5 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF08865 sub_FFF08865 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF08865(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_000089c6 < 3) {
  sub_FFF1F114(DAT_000089c6);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0887C sub_FFF0887C | 160B | ghidra | callers(0):  */
undefined4 sub_FFF0887C(uint param_1)
{
 uint uVar1;
 char cVar3;
 int iVar2;
 uint uVar4;
 undefined1 *puVar5;
 undefined4 uVar6;
 uVar6 = 2;
 if (((DAT_0000d5f8 & 0x80) == 0) && (cVar3 = sub_FFF0E479(DAT_0000d5f9 & 0xf), cVar3 == '\x01')) {
  uVar1 = param_1 & 0xff;
  if ((uVar1 == 1) && (DAT_000089c5 == -1)) {
   sub_FFF17D5D();
  }
  else {
   if (DAT_0000a8a2 < uVar1) {
    return 2;
   }
   uVar4 = (uint)DAT_0000a8a1;
   puVar5 = &DAT_000089c5;
   for (iVar2 = 0; iVar2 < (int)uVar1; iVar2 = iVar2 + 1) {
    (&DAT_0000a85f)[uVar4] = *puVar5;
    uVar4 = uVar4 + 1 & 0xff;
    if (uVar4 == 0x41) {
     uVar4 = 0;
    }
    puVar5 = puVar5 + 1;
   }
   DAT_0000a8a1 = (byte)uVar4;
   DAT_0000a8a2 = DAT_0000a8a0 - (DAT_0000a8a1 + 1);
   if (DAT_0000a8a0 <= uVar4) {
    DAT_0000a8a2 = DAT_0000a8a2 + 0x41;
   }
   if ((DAT_0000a8a3 & 0x80) == 0) {
    sub_FFF17C27();
   }
  }
  uVar6 = 0;
 }
 return uVar6;
}

/* @@ 0xFFF0891C sub_FFF0891C | 23B | ghidra | callers(0):  */
undefined4 sub_FFF0891C(void)
{
 if (DAT_0000aaf8 == '\x01') {
  DAT_00008a3a = 1;
 }
 return 0;
}

/* @@ 0xFFF08933 sub_FFF08933 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF08933(void)
{
 if (DAT_0000aaf8 == '\x03') {
  DAT_00008a39 = 1;
 }
 return 0;
}

/* @@ 0xFFF0894A sub_FFF0894A | 357B | ghidra | callers(0):  */
undefined4 sub_FFF0894A(char param_1)
{
 char cVar1;
 bool bVar2;
 byte bVar5;
 uint uVar3;
 int iVar4;
 char cVar6;
 byte bVar8;
 char *pcVar7;
 char *pcVar9;
 uint *puVar10;
 undefined4 uVar11;
 char local_7c;
 byte local_7b;
 char local_7a;
 byte local_78;
 uint local_77 [9];
 uint auStack_53 [9];
 char acStack_2f [19];
 bVar5 = sub_FFF073D9(&DAT_000089c6);
 uVar3 = sub_FFF0738E((ushort *)&DAT_000089c7);
 if (bVar5 == 0) {
  return 2;
 }
 if (uVar3 == 0) {
  return 2;
 }
 bVar5 = bVar5 - 1;
 bVar8 = (byte)uVar3;
 if (param_1 == '\x04') {
  if (DAT_000089c9 != 0xff) {
   return 2;
  }
  if (99 < (int)uVar3) {
   return 2;
  }
  sub_FFF2B25E((uint)bVar5,bVar8);
 }
 else {
  if (param_1 != 'r') {
   return 2;
  }
  sub_FFF076AF(DAT_000089c9);
  if (local_7c != '\0') {
   return 2;
  }
  if ((local_7b != 0) && (iVar4 = sub_FFF2B06D(bVar8), iVar4 == 0)) {
   return 2;
  }
  if ((local_7a != '\0') && (99 < (int)uVar3)) {
   return 2;
  }
  if ((local_7b & 1) == 0) {
   local_78 = local_78 & 0xbf;
  }
  else {
   local_78 = local_78 | 0x40;
  }
  iVar4 = sub_FFF076D6(&DAT_000089ca,local_77);
  if (iVar4 != 0) {
   return 2;
  }
  iVar4 = sub_FFF076D6(&DAT_000089f9,auStack_53);
  if (iVar4 != 0) {
   return 2;
  }
  bVar2 = false;
  iVar4 = 2;
  puVar10 = local_77;
  do {
   cVar6 = sub_FFF3F4A2(*puVar10);
   if ((uVar3 == 0x6a) || (uVar3 == 0x6b)) {
    if ((cVar6 < '\x17') || ('\x1b' < cVar6)) goto LAB_fff08a26;
   }
   else if (((uVar3 == 0x6c) || (uVar3 == 0x6d)) && ((cVar6 < '\x1c' || ('\x1c' < cVar6)))) {
LAB_fff08a26:
    bVar2 = true;
   }
   puVar10 = puVar10 + 9;
   iVar4 = iVar4 + -1;
  } while (iVar4 != 0);
  if (bVar2) {
   return 2;
  }
  pcVar7 = &DAT_00008a28;
  pcVar9 = &DAT_00008a28;
  cVar6 = '\x10';
  do {
   cVar1 = *pcVar9;
   if (((cVar1 == -4) || (cVar1 == -2)) || (cVar1 == -3)) break;
   cVar6 = cVar6 + -1;
   pcVar9 = pcVar9 + 1;
  } while (cVar6 != '\0');
  if (cVar6 != '\0') {
   return 2;
  }
  pcVar9 = acStack_2f;
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar9 = *pcVar7;
   pcVar9 = pcVar9 + 1;
   pcVar7 = pcVar7 + 1;
  }
  uVar11 = 0xfff08a72;
  sub_FFF28053(acStack_2f,'\x10',-1,-4);
  sub_FFF2B1FC((uint)bVar5,bVar8,&local_78,0,CONCAT13(local_7a,(int3)uVar11));
 }
 if (99 < (int)uVar3) {
  bVar5 = 0;
 }
 iVar4 = sub_FFF2D184(bVar5,bVar8);
 if (iVar4 != 0) {
  sub_FFF3C4DD();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF08AAF sub_FFF08AAF | 77B | ghidra | callers(0):  */
undefined4 sub_FFF08AAF(void)
{
 int iVar1;
 uint uVar2;
 undefined4 uVar3;
 char local_2c;
 byte local_2b;
 char local_2a;
 uint local_28 [9];
 sub_FFF075B0(&DAT_000089c6);
 uVar3 = 2;
 if ((local_2c == '\0') && (iVar1 = sub_FFF076D6(&DAT_000089c8,local_28), iVar1 == 0)) {
  uVar2 = sub_FFF06B44(local_28[0]);
  if (local_2b == uVar2) {
   uVar2 = sub_FFF06BB6((uint)local_2b,local_2a);
   sub_FFF1754D(uVar2,(byte *)local_28,0x24);
   uVar3 = 0;
  }
 }
 return uVar3;
}

/* @@ 0xFFF08AFC sub_FFF08AFC | 191B | ghidra | callers(0):  */
undefined4 sub_FFF08AFC(char param_1)
{
 uint uVar1;
 int iVar2;
 char cVar4;
 undefined1 *puVar3;
 undefined1 *puVar5;
 byte bVar7;
 uint uVar6;
 char *pcVar8;
 undefined4 uVar9;
 uVar1 = (uint)DAT_000089c6;
 iVar2 = sub_FFF07836(DAT_000089c6);
 uVar9 = 2;
 if (iVar2 == 0) {
  uVar6 = (uint)(byte)(param_1 - 1U);
  iVar2 = sub_FFF1AAED(-0x67f6f,&DAT_000089c7,uVar6);
  if ((iVar2 != 0) &&
   (((DAT_0000a859 == 0 || (DAT_0000a859 == uVar1)) ||
    (cVar4 = sub_FFF1B259(&DAT_000089c7,param_1 - 1U,'*'), cVar4 == '\0')))) {
   bVar7 = 0;
   iVar2 = 0;
   pcVar8 = &DAT_000089c7;
   while ((iVar2 < (int)uVar6 &&
      ((cVar4 = *pcVar8, pcVar8 = pcVar8 + 1, cVar4 != '*' || (bVar7 = bVar7 + 1, bVar7 < 2))
      ))) {
    iVar2 = iVar2 + 1;
   }
   if (bVar7 < 2) {
    puVar3 = sub_FFF17B85(uVar1);
    for (iVar2 = 0x46; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar3 = 0x20;
     puVar3 = puVar3 + 1;
    }
    puVar3 = sub_FFF17B85(uVar1);
    puVar5 = &DAT_000089c7;
    for (; uVar6 != 0; uVar6 = uVar6 - 1) {
     *puVar3 = *puVar5;
     puVar3 = puVar3 + 1;
     puVar5 = puVar5 + 1;
    }
    sub_FFF17AE8(uVar1);
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    if (uVar1 == DAT_0000a85b) {
     sub_FFF17D3C();
    }
    if (uVar1 == DAT_0000c10b) {
     sub_FFF3C4ED();
    }
    uVar9 = 0;
   }
  }
 }
 return uVar9;
}

/* @@ 0xFFF08BBB sub_FFF08BBB | 120B | ghidra | callers(0):  */
undefined4 sub_FFF08BBB(void)
{
 byte bVar1;
 uint uVar2;
 byte bVar3;
 byte bVar4;
 undefined4 uVar5;
 uVar5 = 2;
 if ((DAT_00003462 == '\x01') && (uVar2 = sub_FFF082E7(DAT_000089c6), uVar2 != 0xff)) {
  bVar3 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
  bVar1 = DAT_0000d5f2 >> 4;
  bVar4 = sub_FFF1A563((int)(char)bVar3);
  if ((int)uVar2 <= (int)(uint)bVar4) {
   (&DAT_0000c142)[(char)bVar3 * 3 + (uint)bVar1] = (char)uVar2;
   sub_FFF1A68E(bVar3,(uint)bVar1);
   sub_FFF1A6AC();
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   uVar5 = 0;
  }
 }
 return uVar5;
}

/* @@ 0xFFF08C33 sub_FFF08C33 | 85B | ghidra | callers(0):  */
undefined4 sub_FFF08C33(void)
{
 byte bVar3;
 uint uVar1;
 uint uVar2;
 undefined4 uVar4;
 uVar4 = 2;
 bVar3 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 uVar1 = (uint)bVar3;
 if ((((uVar1 != 4) && (uVar1 != 6)) && (uVar1 != 5)) &&
  (uVar2 = sub_FFF082E7(DAT_000089c6), (int)uVar2 < 0xe)) {
  (&DAT_0000c17e)[uVar1 * 3 + (uint)DAT_0000d5ff] = (char)uVar2;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  uVar4 = 0;
 }
 return uVar4;
}

