/* @@ 0xFFF30325 sub_FFF30325 | 934B | ghidra | callers(0):  | strings: ----/--/-- --:------; --:--:-- */
void sub_FFF30325(void)
{
 byte bVar1;
 undefined4 uVar2;
 char cVar9;
 uint uVar3;
 uint uVar4;
 int iVar5;
 char *pcVar6;
 undefined1 *puVar7;
 uint uVar8;
 undefined1 *puVar10;
 char *pcVar11;
 char cVar12;
 char cVar13;
 undefined2 uVar14;
 byte local_20 [4];
 undefined *local_1c;
 bVar1 = DAT_000034a2;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 DAT_0000b21e = DAT_0000d61c + '\x01';
 uVar2 = sub_FFF4B45C();
 DAT_0000b21f._0_1_ = (undefined1)uVar2;
 sub_FFF2649D(&DAT_0000b219,DAT_0000c33a);
 DAT_0000b1fb._1_1_ = (byte)(DAT_0000d61a._0_1_ + 1U) / 10 + 0x30;
 DAT_0000b1fb._0_1_ = 0x20;
 DAT_0000b1fb._2_1_ = (byte)(DAT_0000d61a._0_1_ + 1U) % 10 + 0x30;
 if (DAT_0000b1fb._1_1_ == '0') {
  DAT_0000b1fb._1_1_ = '\x0f';
 }
 if (DAT_0000b1fb._2_1_ == '0') {
  DAT_0000b1fb._2_1_ = '\x0f';
 }
 if (DAT_0000d61c == '\x01') {
  cVar9 = sub_FFF2BE21();
  uVar3 = sub_FFF1B387(0x34b2,8,cVar9);
  cVar9 = sub_FFF2BE21();
  uVar4 = sub_FFF1B387(0x34ba,8,cVar9);
  uVar2 = 0xfff303f7;
  iVar5 = sub_FFF59E54(&DAT_000034a6);
  if ((iVar5 != 0) || ((bVar1 & 0x40) != 0)) {
   sub_FFF2F87B(&DAT_0000b221,(undefined1 *)&DAT_0000b241);
   goto LAB_fff306bf;
  }
  if ((uVar3 == 0) && (uVar4 == 0)) {
   sub_FFF2509E(&DAT_0000b261,DAT_000034ca,'\0','\x01',CONCAT13(1,(int3)uVar2));
   DAT_0000b21f._1_1_ = (byte)DAT_0000b21f | 0x80;
   goto LAB_fff306bf;
  }
  uVar2 = 0xfff3042b;
  sub_FFF2F87B(&DAT_0000b221,(undefined1 *)&DAT_0000b241);
  sub_FFF2509E(&DAT_0000b261,DAT_000034ca,'\0','\x01',CONCAT13(1,(int3)uVar2));
  pcVar6 = &DAT_0000b261;
  cVar13 = '\t';
  cVar12 = '.';
  cVar9 = '\n';
 }
 else {
  if (DAT_0000d61c != '\x02') {
   if (DAT_0000d61c == '\x03') {
    iVar5 = sub_FFF54932(&local_1c,local_20);
    bVar1 = (byte)DAT_0000b21f | 0x80;
    if (iVar5 != 0) {
     if (local_1c == (undefined *)0x0) {
      bVar1 = (byte)DAT_0000b21f & 0xcf | 0xe0;
     }
     else {
      uVar3 = (uint)local_20[0];
      if (uVar3 != 0xff) {
       if (DAT_0000c412 == '\x02') {
        DAT_0000b221 = (byte)((uVar3 + 8) % 0x10 << 4) | 8;
       }
       else if (DAT_0000c412 == '\0') {
        DAT_0000b221 = 0x10 - local_20[0] & 0xf;
       }
       else {
        DAT_0000b221 = (byte)((uVar3 & 0xf) << 4);
       }
       bVar1 = (byte)DAT_0000b21f & 0xcf | 0xd0;
      }
     }
    }
    DAT_0000b21f._1_1_ = bVar1;
    _DAT_0000b222 = DAT_000034f8;
    sub_FFF2F9C5(&DAT_0000b224,&DAT_000034e8,DAT_0000c34d);
    sub_FFF2FA3C(&DAT_0000b22e,&DAT_000034ec,DAT_0000c34d);
    uVar14 = 0x648;
    sub_FFF2FAB3((char *)&DAT_0000b239,&DAT_000034e8,&DAT_000034ec);
    sub_FFF2FB0D(&DAT_0000b23f,local_1c,(char)iVar5,DAT_0000c34e,CONCAT22(0x101,uVar14));
    sub_FFF2FF4D(&DAT_0000b246,DAT_000034fa);
    sub_FFF2FCD7(&DAT_0000b248,(uint)DAT_000034f4);
    sub_FFF2FD51(&DAT_0000b24c,(uint)DAT_000034f6,DAT_0000c34f);
    sub_FFF2FE66((char *)((int)&DAT_0000b251 + 3),DAT_000034f0,DAT_0000c34e,'\x01');
    sub_FFF2FFAD(&DAT_0000b25c,0x34fb);
   }
   else if (DAT_0000d61c == '\x04') {
    sub_FFF28862(&DAT_000034ff,'+');
    puVar7 = (undefined1 *)((int)&DAT_0000b21f + 1);
    puVar10 = &DAT_000034ff;
    for (iVar5 = 0x2b; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar7 = *puVar10;
     puVar7 = puVar7 + 1;
     puVar10 = puVar10 + 1;
    }
   }
   else {
    sub_FFF2F777((undefined1 *)((int)&DAT_0000b21f + 1));
    sub_FFF2F813(&DAT_0000b240);
   }
   goto LAB_fff306bf;
  }
  sub_FFF28862(&DAT_000034d4,'\x14');
  puVar7 = (undefined1 *)((int)&DAT_0000b21f + 1);
  puVar10 = &DAT_000034d4;
  for (iVar5 = 0x14; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar7 = *puVar10;
   puVar7 = puVar7 + 1;
   puVar10 = puVar10 + 1;
  }
  iVar5 = sub_FFF7B5FB((char *)&DAT_000034ce,&DAT_fff9c894,3);
  if ((iVar5 == 0) || (iVar5 = sub_FFF7B5FB(&DAT_000034d1,&DAT_fff9c894,3), iVar5 == 0)) {
   pcVar6 = &DAT_0000b234;
   pcVar11 = "----/--/-- --:------";
   for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
    *pcVar6 = *pcVar11;
    pcVar6 = pcVar6 + 1;
    pcVar11 = pcVar11 + 1;
   }
   pcVar6 = &DAT_0000b23f;
   pcVar11 = "--:--:--";
   for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
    *pcVar6 = *pcVar11;
    pcVar6 = pcVar6 + 1;
    pcVar11 = pcVar11 + 1;
   }
  }
  else {
   sub_FFF2F945((undefined2 *)&DAT_0000b234);
   sub_FFF2F981(&DAT_0000b23f,'\x01');
   uVar3 = sub_FFF1A958((uint)DAT_000034d0);
   uVar4 = sub_FFF1A958((uint)DAT_000034cf);
   uVar8 = sub_FFF1A958((uint)DAT_000034ce);
   iVar5 = sub_FFF1B4E3(uVar3 + 2000,uVar4,uVar8);
   DAT_0000b23e = (undefined1)iVar5;
  }
  uVar3 = sub_FFF1B36A(0xb234,10);
  sub_FFF28053(&DAT_0000b234,(char)uVar3,'0','\x0f');
  uVar3 = sub_FFF1B36A(0xb23f,8);
  sub_FFF28053(&DAT_0000b23f,(char)uVar3,'0','\x0f');
  uVar3 = sub_FFF1B36A(0xb234,10);
  sub_FFF28053(&DAT_0000b234,(char)uVar3,'-','\x14');
  uVar3 = sub_FFF1B36A(0xb23f,8);
  sub_FFF28053(&DAT_0000b23f,(char)uVar3,'-','\x14');
  uVar3 = sub_FFF1B36A(0xb23f,8);
  cVar9 = (char)uVar3;
  cVar13 = '\x04';
  cVar12 = ' ';
  pcVar6 = &DAT_0000b23f;
 }
 sub_FFF28053(pcVar6,cVar9,cVar12,cVar13);
LAB_fff306bf:
 sub_FFF2501F(0,&DAT_0000b26b);
 return;
}

/* @@ 0xFFF306CB sub_FFF306CB | 7B | ghidra | callers(0):  */
void sub_FFF306CB(void)
{
 sub_FFF52032();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF306D2 sub_FFF306D2 | 21B | ghidra | callers(0):  */
void sub_FFF306D2(void)
{
 sub_FFF52032();
 sub_FFF2E6C3();
 DAT_0000b21e = 0;
 DAT_0000b284 = 0;
 return;
}

/* @@ 0xFFF306E7 sub_FFF306E7 | 504B | ghidra | callers(0):  | strings: -- No Name --   ;         ; GRP  ; DUP-; DUP+ */
void sub_FFF306E7(void)
{
 byte bVar1;
 char cVar6;
 uint uVar2;
 char *pcVar3;
 undefined1 *puVar4;
 undefined *puVar5;
 char *pcVar7;
 undefined2 *puVar8;
 undefined1 *puVar9;
 int iVar10;
 undefined4 *puVar11;
 bool bVar12;
 undefined2 uVar13;
 sub_FFF51E7A();
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 cVar6 = sub_FFF2BE21();
 uVar2 = sub_FFF1B387(0x904,0x10,cVar6);
 if (uVar2 == 0) {
  DAT_0000b229 = 1;
  cVar6 = sub_FFF2BE7B();
  if (cVar6 == '\x01') {
   puVar4 = &DAT_0000b219;
   puVar9 = &DAT_fff9ea5b;
   for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
    *puVar4 = *puVar9;
    puVar4 = puVar4 + 1;
    puVar9 = puVar9 + 1;
   }
  }
  else {
   pcVar3 = &DAT_0000b219;
   pcVar7 = "-- No Name --   ";
   for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
    *pcVar3 = *pcVar7;
    pcVar3 = pcVar3 + 1;
    pcVar7 = pcVar7 + 1;
   }
  }
 }
 else {
  DAT_0000b229 = 0;
  puVar4 = &DAT_0000b219;
  puVar9 = &DAT_00000904;
  for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar4 = *puVar9;
   puVar4 = puVar4 + 1;
   puVar9 = puVar9 + 1;
  }
 }
 puVar4 = &DAT_0000b22a;
 puVar8 = &DAT_00000914;
 for (iVar10 = 8; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar4 = *(undefined1 *)puVar8;
  puVar4 = puVar4 + 1;
  puVar8 = (undefined2 *)((int)puVar8 + 1);
 }
 puVar4 = &DAT_0000b232;
 puVar9 = &DAT_0000091c;
 for (iVar10 = 8; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar4 = *puVar9;
  puVar4 = puVar4 + 1;
  puVar9 = puVar9 + 1;
 }
 iVar10 = sub_FFF7B5FB(&DAT_0000b232,"        ",8);
 bVar12 = iVar10 == 0;
 pcVar3 = (char *)((int)&DAT_0000b239 + 1);
 pcVar7 = "GRP  ";
 for (iVar10 = 5; iVar10 != 0; iVar10 = iVar10 + -1) {
  *pcVar3 = *pcVar7;
  pcVar3 = pcVar3 + 1;
  pcVar7 = pcVar7 + 1;
 }
 DAT_0000b23d = (byte)(DAT_00000924 + 1U) / 10 + 0x30;
 DAT_0000b23e = (byte)(DAT_00000924 + 1U) % 10 + 0x30;
 uVar13 = 0x7cb;
 sub_FFF28053((char *)((int)&DAT_0000b239 + 1),'\x05','0','\x0f');
 puVar4 = &DAT_0000b23f;
 puVar9 = &DAT_00000925;
 for (iVar10 = 0xb; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar4 = *puVar9;
  puVar4 = puVar4 + 1;
  puVar9 = puVar9 + 1;
 }
 if ((DAT_0000b248 == '\x0f') && (DAT_0000b249 == '\x0f')) {
  puVar4 = &DAT_0000b247;
  puVar9 = &DAT_fff9ea8c;
  for (iVar10 = 3; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar4 = *puVar9;
   puVar4 = puVar4 + 1;
   puVar9 = puVar9 + 1;
  }
 }
 if (DAT_00000930 == '\x01') {
  puVar11 = &aDup;
 }
 else {
  if (DAT_00000930 != '\x02') {
   puVar4 = &DAT_0000b24a;
   for (iVar10 = 4; iVar10 != 0; iVar10 = iVar10 + -1) {
    *puVar4 = 0x20;
    puVar4 = puVar4 + 1;
   }
   goto LAB_fff30820;
  }
  puVar11 = &aDup_0;
 }
 _DAT_0000b24a = *puVar11;
LAB_fff30820:
 bVar1 = DAT_0000b24e | 0x80;
 if ((DAT_00000933 != '\0') && (!bVar12)) {
  DAT_0000b24f = DAT_00000932 << 4;
  bVar1 = DAT_0000b24e & 0xcf | 0xc0 | (DAT_00000931 & 3) << 4;
 }
 DAT_0000b24e = bVar1;
 cVar6 = DAT_00000933;
 if (bVar12) {
  cVar6 = '\0';
 }
 sub_FFF2FB0D(&DAT_0000b250,DAT_00000934,cVar6,DAT_0000c34e,CONCAT22(0x100,uVar13));
 if (((DAT_00000938._0_1_ == -0x67) && ((char)DAT_00000938 == -0x67)) || (bVar12)) {
  puVar5 = &DAT_0000b257;
  for (iVar10 = 5; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar5 = 0x14;
   puVar5 = puVar5 + 1;
  }
 }
 else {
  sub_FFF1ACD2(&DAT_0000b257,(byte *)&DAT_00000938,1);
  sub_FFF1ACD2(&DAT_0000b25a,(byte *)((int)&DAT_00000938 + 1),1);
  sub_FFF28053(&DAT_0000b257,'\x01','0','\x04');
  sub_FFF28053(&DAT_0000b257,'\x05','0','\x0f');
 }
 DAT_0000b259 = 0x3a;
 sub_FFF2501F(0,&DAT_0000b25c);
 return;
}

/* @@ 0xFFF308DF sub_FFF308DF | 90B | ghidra | callers(0):  */
void sub_FFF308DF(void)
{
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 DAT_0000b21a = 4;
 DAT_0000b219 = DAT_0000c0fd + '\x01';
 DAT_0000b23b = 1;
 if (DAT_0000c0fd == '\x01') {
  sub_FFF30BDD();
 }
 else if (DAT_0000c0fd == '\x02') {
  sub_FFF31101('\0');
 }
 else if (DAT_0000c0fd == '\x03') {
  sub_FFF312EB();
 }
 else {
  sub_FFF30996();
 }
 sub_FFF2501F(0,&DAT_0000b26f);
 return;
}

/* @@ 0xFFF30939 sub_FFF30939 | 51B | ghidra | callers(0):  */
void sub_FFF30939(void)
{
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 _DAT_0000b219 = 0x101;
 DAT_0000b23b = 0;
 sub_FFF31101('\x01');
 sub_FFF2501F(0,&DAT_0000b26f);
 return;
}

/* @@ 0xFFF3096C sub_FFF3096C | 42B | ghidra | callers(1): sub_FFF30996 */
void sub_FFF3096C(uint param_1,byte *param_2)
{
 byte bVar1;
 uint uVar2;
 if ((param_1 & 0xffff) == 0xffff) {
  *param_2 = 0xff;
 }
 else {
  uVar2 = ((param_1 & 0xffff) << 2) / 0x2d;
  bVar1 = (char)((uVar2 & 0xff) >> 1) + ((byte)uVar2 & 1);
  *param_2 = bVar1;
  if (0xf < bVar1) {
   *param_2 = 0;
   return;
  }
 }
 return;
}

/* @@ 0xFFF30996 sub_FFF30996 | 583B | ghidra | callers(1): sub_FFF308DF */
void sub_FFF30996(void)
{
 uint uVar1;
 bool bVar6;
 bool bVar7;
 undefined *puVar2;
 int iVar3;
 undefined2 *puVar4;
 undefined4 *puVar5;
 undefined1 *puVar8;
 undefined1 *puVar9;
 ushort uVar10;
 uint uVar11;
 undefined2 uVar12;
 byte local_38 [8];
 undefined2 local_30;
 undefined2 local_2e;
 undefined2 local_2c;
 undefined1 auStack_28 [4];
 byte abStack_24 [4];
 byte abStack_20 [4];
 byte abStack_1c [4];
 byte local_18 [4];
 bVar6 = sub_FFF54E36();
 bVar7 = sub_FFF54DC9();
 if (bVar7) {
  sub_FFF54DF9((char *)local_38,bVar6);
  sub_FFF54E12((char *)(local_38 + 4),bVar6);
  puVar2 = (undefined *)sub_FFF54E2B(bVar6);
  if (bVar6) {
   sub_FFF395DA(auStack_28);
   sub_FFF1ACD2((char *)&local_30,abStack_24,3);
   uVar11 = 0xffff;
   uVar10 = 0xffff;
  }
  else {
   iVar3 = sub_FFF1AE70(&DAT_00000b1a,6);
   if (iVar3 == 0) {
    puVar4 = &local_30;
    puVar8 = &DAT_00000b1a;
    for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
     *(undefined1 *)puVar4 = *puVar8;
     puVar4 = (undefined2 *)((int)puVar4 + 1);
     puVar8 = puVar8 + 1;
    }
   }
   else {
    sub_FFF1AEBA(abStack_20,&DAT_00000b14,6);
    uVar12 = 0xa4e;
    sub_FFF1AEBA(abStack_1c,&DAT_00000b1a,6);
    sub_FFF5CBFC(abStack_20,abStack_1c,abStack_20,abStack_1c,CONCAT22(DAT_0000c338 * 5,uVar12));
    sub_FFF1ACD2((char *)&local_30,abStack_1c,6);
   }
   uVar11 = (uint)DAT_00000b2e;
   uVar10 = DAT_00000b2c;
  }
  DAT_0000b23c = 0;
  puVar8 = &DAT_0000b238;
  puVar9 = &aMy_1;
  for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar8 = *puVar9;
   puVar8 = puVar8 + 1;
   puVar9 = puVar9 + 1;
  }
  sub_FFF3096C((uint)uVar10,local_18);
 }
 else {
  local_38[0] = 0xff;
  local_38[1] = 0xff;
  local_38[2] = 0xff;
  local_38[3] = 0xff;
  local_38[4] = 0xff;
  local_38[5] = 0xff;
  local_38[6] = 0xff;
  local_38[7] = 0xff;
  puVar4 = &local_30;
  for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
   *(undefined1 *)puVar4 = 0xff;
   puVar4 = (undefined2 *)((int)puVar4 + 1);
  }
  uVar11 = 0xffff;
  DAT_0000b23c = 0;
  puVar8 = &DAT_0000b238;
  puVar9 = &aMy_1;
  puVar2 = (undefined *)0x7fffffff;
  uVar10 = 0xffff;
  for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar8 = *puVar9;
   puVar8 = puVar8 + 1;
   puVar9 = puVar9 + 1;
  }
  local_18[0] = 0xff;
 }
 uVar1 = (uint)local_18[0];
 if (uVar1 == 0xff) {
  DAT_0000b21b = DAT_0000b21b & 0x8f | 0x80;
 }
 else {
  DAT_0000b21b = DAT_0000b21b & 0xcf | 0xd0;
  if (DAT_0000c412 == '\x02') {
   DAT_0000b21c = (byte)((uVar1 + 8) % 0x10 << 4) | 8;
  }
  else if (DAT_0000c412 == '\0') {
   DAT_0000b21c = 0x10 - local_18[0] & 0xf;
  }
  else {
   DAT_0000b21c = (byte)((uVar1 & 0xf) << 4);
  }
 }
 sub_FFF2FCD7(&DAT_0000b245,(uint)uVar10);
 sub_FFF2F9C5(&DAT_0000b21d,local_38,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_0000b227,local_38 + 4,DAT_0000c34d);
 sub_FFF2FAB3(&DAT_0000b232,local_38,local_38 + 4);
 sub_FFF2FE66(&DAT_0000b23d,puVar2,DAT_0000c34e,'\x01');
 sub_FFF2FD51(&DAT_0000b249,uVar11,DAT_0000c34f);
 iVar3 = sub_FFF1AE70((byte *)((int)&local_30 + 1),1);
 if (iVar3 == 0) {
  puVar5 = &DAT_0000b251;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *(undefined1 *)puVar5 = 0x14;
   puVar5 = (undefined4 *)((int)puVar5 + 1);
  }
  DAT_0000b251._2_1_ = 0x3a;
  DAT_0000b256 = 0x3a;
  return;
 }
 puVar5 = &DAT_0000b251;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar5 = 0x20;
  puVar5 = (undefined4 *)((int)puVar5 + 1);
 }
 sub_FFF28053((char *)&local_30,'\x01','0','\x04');
 sub_FFF28053((char *)&local_30,'\x06','0','\x0f');
 DAT_0000b251._0_2_ = local_30;
 DAT_0000b251._2_1_ = 0x3a;
 ram0x0000b254 = local_2e;
 DAT_0000b256 = 0x3a;
 _DAT_0000b257 = local_2c;
 return;
}

/* @@ 0xFFF30BDD sub_FFF30BDD | 524B | ghidra | callers(1): sub_FFF308DF */
void sub_FFF30BDD(void)
{
 uint uVar1;
 byte bVar2;
 bool bVar7;
 byte bVar8;
 byte bVar9;
 undefined1 *puVar3;
 undefined2 *puVar4;
 undefined4 *puVar5;
 undefined1 *puVar6;
 int iVar10;
 undefined *puVar11;
 undefined *puVar12;
 uint uVar13;
 bool bVar14;
 undefined2 uVar15;
 undefined1 auStack_44 [12];
 byte local_38 [8];
 undefined2 local_30 [2];
 undefined4 local_2c;
 char local_28;
 ushort local_24;
 bVar7 = sub_FFF54DC9();
 local_28 = sub_FFF48A01();
 puVar6 = auStack_44;
 puVar3 = auStack_44;
 if ((bool)local_28) {
  puVar3 = &DAT_00000ba1;
  for (iVar10 = 9; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar6 = *puVar3;
   puVar6 = puVar6 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4A428((char *)local_38,&DAT_00000baa);
  sub_FFF4A49F((char *)(local_38 + 4),&DAT_00000bb3);
  puVar11 = (undefined *)sub_FFF54DAC(0);
  bVar8 = sub_FFF54DBB(0);
  bVar14 = puVar11 == (undefined *)0x0;
  if (bVar14) {
   bVar8 = 0;
  }
  bVar9 = sub_FFF4A521(&DAT_00000bbd);
  puVar12 = DAT_00000bc8;
  uVar13 = (uint)DAT_00000bc2;
  local_24 = DAT_00000bc4;
  local_30[0] = _DAT_00000bbf;
  local_2c = _DAT_00000bf7;
  if ((bVar7) && (iVar10 = sub_FFF48A0F(), iVar10 != 0)) {
   bVar7 = true;
  }
  else {
   bVar7 = false;
  }
  if (!bVar7) {
   puVar11 = (undefined *)((int)&vec_Reset + 3);
   bVar8 = 0xff;
   bVar14 = false;
  }
 }
 else {
  for (iVar10 = 9; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar3 = 0x20;
   puVar3 = puVar3 + 1;
  }
  local_38[0] = 0xff;
  local_38[1] = 0xff;
  local_38[2] = 0xff;
  local_38[3] = 0xff;
  local_38[4] = 0xff;
  local_38[5] = 0xff;
  local_38[6] = 0xff;
  local_38[7] = 0xff;
  bVar9 = 0xff;
  bVar7 = false;
  uVar13 = 0xffff;
  puVar4 = local_30;
  puVar11 = (undefined *)((int)&vec_Reset + 3);
  puVar12 = (undefined *)0x7fffffff;
  bVar8 = 0xff;
  bVar14 = false;
  local_24 = 0xffff;
  for (iVar10 = 2; iVar10 != 0; iVar10 = iVar10 + -1) {
   *(undefined1 *)puVar4 = 0xff;
   puVar4 = (undefined2 *)((int)puVar4 + 1);
  }
  puVar5 = &local_2c;
  for (iVar10 = 4; iVar10 != 0; iVar10 = iVar10 + -1) {
   *(undefined1 *)puVar5 = 0xff;
   puVar5 = (undefined4 *)((int)puVar5 + 1);
  }
 }
 DAT_0000b23c = 1;
 puVar6 = &DAT_0000b238;
 puVar3 = &aRx_1;
 for (iVar10 = 3; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar6 = *puVar3;
  puVar6 = puVar6 + 1;
  puVar3 = puVar3 + 1;
 }
 bVar2 = DAT_0000b21b | 0x80;
 if ((local_28 != '\0') && (uVar1 = (uint)bVar8, uVar1 != 0xff)) {
  if (bVar14) {
   DAT_0000b21b = DAT_0000b21b & 0xcf | 0xe0;
  }
  else {
   DAT_0000b21b = DAT_0000b21b & 0xcf | 0xd0;
  }
  if (DAT_0000c412 == '\x02') {
   DAT_0000b21c = (byte)((uVar1 + 8) % 0x10 << 4) | 8;
  }
  else if (DAT_0000c412 == '\0') {
   DAT_0000b21c = 0x10 - bVar8 & 0xf;
  }
  else {
   DAT_0000b21c = (byte)((uVar1 & 0xf) << 4);
  }
  bVar2 = DAT_0000b21b;
 }
 DAT_0000b21b = bVar2;
 sub_FFF2F9C5(&DAT_0000b21d,local_38,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_0000b227,local_38 + 4,DAT_0000c34d);
 sub_FFF2FAB3(&DAT_0000b232,local_38,local_38 + 4);
 uVar15 = 0xda0;
 sub_FFF2FE66(&DAT_0000b23d,puVar12,DAT_0000c34e,'\x01');
 sub_FFF2FB0D(&DAT_0000b245,puVar11,bVar7,DAT_0000c34e,CONCAT22(0x101,uVar15));
 puVar6 = auStack_44;
 puVar3 = &DAT_0000b266;
 for (iVar10 = 9; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar3 = *puVar6;
  puVar3 = puVar3 + 1;
  puVar6 = puVar6 + 1;
 }
 sub_FFF2FF4D(&DAT_0000b24c,bVar9);
 sub_FFF2FCD7(&DAT_0000b24e,uVar13);
 sub_FFF2FD51((char *)((int)&DAT_0000b251 + 1),(uint)local_24,DAT_0000c34f);
 sub_FFF2FFAD(&DAT_0000b25c,(int)&local_2c);
 _DAT_0000b25a = local_30[0];
 return;
}

/* @@ 0xFFF30DE9 sub_FFF30DE9 | 292B | ghidra | callers(2): sub_FFF2CE24, sub_FFF3B9FA */
void sub_FFF30DE9(void)
{
 undefined1 *puVar1;
 undefined2 *puVar2;
 char cVar4;
 uint uVar3;
 undefined1 *puVar5;
 int iVar6;
 byte local_38 [4];
 byte local_34 [4];
 undefined4 uStack_30;
 undefined4 uStack_2c;
 undefined1 auStack_28 [24];
 puVar1 = &DAT_0000b167;
 for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar2 = &DAT_0000b177;
 puVar1 = &DAT_fff9c96b;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 puVar2 = &DAT_0000b17a;
 puVar1 = &DAT_fff9c96b;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 if (DAT_0000c0fd == '\x02') {
  cVar4 = sub_FFF5BBC8();
  sub_FFF56576(local_34,local_38);
  if (cVar4 != '\0') {
   cVar4 = sub_FFF5BB70((uint)local_34[0]);
   if ((int)cVar4 <= (int)(uint)local_38[0]) {
    if (cVar4 == 0) {
     uVar3 = sub_FFF5BB46();
     local_34[0] = (byte)uVar3;
    }
    local_38[0] = 0;
    sub_FFF56582(local_34[0],0);
   }
  }
  if ((local_34[0] == 0xff) || (local_38[0] == 0xff)) {
   sub_FFF54920();
  }
  else {
   sub_FFF5BBD1((int)&uStack_30,local_34[0],(uint)local_38[0]);
   puVar1 = &DAT_0000b167;
   puVar5 = auStack_28 + 6;
   for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
    *puVar1 = *puVar5;
    puVar1 = puVar1 + 1;
    puVar5 = puVar5 + 1;
   }
   puVar2 = &DAT_0000b177;
   puVar1 = auStack_28;
   for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
    *(undefined1 *)puVar2 = *puVar1;
    puVar2 = (undefined2 *)((int)puVar2 + 1);
    puVar1 = puVar1 + 1;
   }
   puVar2 = &DAT_0000b17a;
   puVar1 = auStack_28 + 3;
   for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
    *(undefined1 *)puVar2 = *puVar1;
    puVar2 = (undefined2 *)((int)puVar2 + 1);
    puVar1 = puVar1 + 1;
   }
   sub_FFF548F6(&uStack_30,&uStack_2c);
   sub_FFF54CBF(1);
  }
  sub_FFF5498B();
 }
 else {
  if (DAT_0000c0fd == '\x03') {
   if (DAT_0000d189 == '\x02') {
    if (1 < DAT_0000d18a) {
     sub_FFF5BBBF(&DAT_0000b167,DAT_0000d18a - 1);
    }
   }
   else if (DAT_0000d189 == '\x03') {
    sub_FFF5BBD1((int)&uStack_30,DAT_0000d18a,(uint)DAT_0000d18b);
    puVar1 = &DAT_0000b167;
    puVar5 = auStack_28 + 6;
    for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar1 = *puVar5;
     puVar1 = puVar1 + 1;
     puVar5 = puVar5 + 1;
    }
    puVar2 = &DAT_0000b177;
    puVar1 = auStack_28;
    for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
     *(undefined1 *)puVar2 = *puVar1;
     puVar2 = (undefined2 *)((int)puVar2 + 1);
     puVar1 = puVar1 + 1;
    }
    puVar2 = &DAT_0000b17a;
    puVar1 = auStack_28 + 3;
    for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
     *(undefined1 *)puVar2 = *puVar1;
     puVar2 = (undefined2 *)((int)puVar2 + 1);
     puVar1 = puVar1 + 1;
    }
   }
  }
  sub_FFF54CBF(0);
 }
 sub_FFF28759('\0');
 return;
}

/* @@ 0xFFF30F0D sub_FFF30F0D | 93B | ghidra | callers(1): sub_FFF3B9FE */
void sub_FFF30F0D(void)
{
 byte bVar3;
 byte bVar4;
 undefined1 *puVar1;
 undefined2 *puVar2;
 undefined1 *puVar5;
 int iVar6;
 undefined4 uStack_24;
 undefined4 uStack_20;
 undefined1 auStack_1c [24];
 bVar3 = sub_FFF5595C();
 bVar4 = sub_FFF559A9();
 sub_FFF5BBD1((int)&uStack_24,bVar3,(uint)bVar4);
 puVar1 = &DAT_0000b167;
 puVar5 = auStack_1c + 6;
 for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = *puVar5;
  puVar1 = puVar1 + 1;
  puVar5 = puVar5 + 1;
 }
 puVar2 = &DAT_0000b177;
 puVar1 = auStack_1c;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 puVar2 = &DAT_0000b17a;
 puVar1 = auStack_1c + 3;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 sub_FFF548F6(&uStack_24,&uStack_20);
 sub_FFF54CBF(1);
 sub_FFF5498B();
 sub_FFF28759('\0');
 return;
}

/* @@ 0xFFF30F6A sub_FFF30F6A | 12B | ghidra | callers(2): sub_FFF31101, sub_FFF312EB */
void sub_FFF30F6A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b167;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF30F76 sub_FFF30F76 | 11B | ghidra | callers(2): sub_FFF31101, sub_FFF312EB */
void sub_FFF30F76(undefined1 *param_1)
{
 undefined2 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b177;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *(undefined1 *)puVar1;
  param_1 = param_1 + 1;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
 }
 return;
}

/* @@ 0xFFF30F81 sub_FFF30F81 | 11B | ghidra | callers(2): sub_FFF31101, sub_FFF312EB */
void sub_FFF30F81(undefined1 *param_1)
{
 undefined2 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b17a;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *(undefined1 *)puVar1;
  param_1 = param_1 + 1;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
 }
 return;
}

/* @@ 0xFFF30F8C sub_FFF30F8C | 101B | ghidra | callers(1): sub_FFF3104F */
void sub_FFF30F8C(char *param_1,byte *param_2)
{
 byte *pbVar1;
 uint uVar2;
 int iVar3;
 param_1[0] = '2';
 param_1[1] = '0';
 uVar2 = 2;
 iVar3 = 0;
LAB_fff30fa4:
 pbVar1 = param_2 + 2;
LAB_fff30fa6:
 sub_FFF1ACD2(param_1 + (uVar2 & 0xff),pbVar1,1);
 uVar2 = (uVar2 & 0xff) + 2;
 do {
  param_1[uVar2 & 0xff] = '/';
  uVar2 = (uVar2 & 0xff) + 1;
  do {
   iVar3 = iVar3 + 1;
   if (2 < iVar3) {
    sub_FFF28053(param_1,'\n','0','\x0f');
    return;
   }
   if (iVar3 == 0) goto LAB_fff30fa4;
   pbVar1 = param_2 + 1;
   if (iVar3 == 1) goto LAB_fff30fa6;
   sub_FFF1ACD2(param_1 + (uVar2 & 0xff),param_2,1);
   uVar2 = (uVar2 & 0xff) + 2;
  } while (1 < iVar3);
 } while( true );
}

/* @@ 0xFFF30FF1 sub_FFF30FF1 | 94B | ghidra | callers(1): sub_FFF3104F */
void sub_FFF30FF1(char *param_1,byte *param_2,char param_3,char param_4)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 iVar1 = 3;
 if (param_3 == '\0') {
  iVar1 = 2;
 }
 uVar2 = 0;
 for (iVar3 = 0; iVar3 < iVar1; iVar3 = iVar3 + 1) {
  sub_FFF1ACD2(param_1 + (uVar2 & 0xff),param_2,1);
  uVar2 = (uVar2 & 0xff) + 2;
  if (iVar3 != iVar1 + -1) {
   param_1[uVar2 & 0xff] = ':';
   uVar2 = (uVar2 & 0xff) + 1;
  }
  param_2 = param_2 + 1;
 }
 if ((param_4 != '\0') && (*param_1 == '0')) {
  *param_1 = ' ';
 }
 sub_FFF28053(param_1,(char)uVar2,'0','\x0f');
 return;
}

/* @@ 0xFFF3104F sub_FFF3104F | 102B | ghidra | callers(1): sub_FFF310B5 */
void sub_FFF3104F(char *param_1,char *param_2,byte *param_3,byte *param_4)
{
 int iVar1;
 char *pcVar2;
 iVar1 = sub_FFF7B5FB((char *)param_3,&DAT_fff9c894,3);
 if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB((char *)param_4,&DAT_fff9c894,3), iVar1 != 0)) {
  sub_FFF30F8C(param_1,param_3);
  sub_FFF30FF1(param_2,param_4,'\x01','\x01');
  return;
 }
 pcVar2 = param_1;
 for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
  *pcVar2 = '\x14';
  pcVar2 = pcVar2 + 1;
 }
 param_1[4] = '/';
 param_1[7] = '/';
 pcVar2 = param_2;
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *pcVar2 = '\x14';
  pcVar2 = pcVar2 + 1;
 }
 param_2[2] = ':';
 param_2[5] = ':';
 return;
}

/* @@ 0xFFF310B5 sub_FFF310B5 | 76B | ghidra | callers(2): sub_FFF31101, sub_FFF312EB */
void sub_FFF310B5(char *param_1,byte *param_2,byte *param_3)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 undefined2 in_stack_ffffffde;
 byte abStack_20 [4];
 byte abStack_1c [4];
 char acStack_18 [8];
 char acStack_10 [12];
 sub_FFF5CBFC(abStack_1c,abStack_20,param_2,param_3,CONCAT22(DAT_0000c338 * 5,in_stack_ffffffde));
 sub_FFF3104F(acStack_10,acStack_18,abStack_1c,abStack_20);
 pcVar2 = acStack_10;
 pcVar1 = param_1;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 param_1[10] = ' ';
 pcVar1 = param_1 + 0xb;
 pcVar2 = acStack_18;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 return;
}

/* @@ 0xFFF31101 sub_FFF31101 | 490B | ghidra | callers(2): sub_FFF308DF, sub_FFF30939 */
void sub_FFF31101(char param_1)
{
 bool bVar1;
 bool bVar5;
 byte bVar6;
 byte bVar7;
 byte *pbVar2;
 undefined1 *puVar3;
 char cVar8;
 uint uVar4;
 undefined1 *puVar9;
 int iVar10;
 bool bVar11;
 undefined2 uVar12;
 byte local_40 [4];
 undefined4 local_3c;
 undefined1 auStack_38 [16];
 byte abStack_28 [4];
 byte abStack_24 [4];
 byte local_20 [4];
 undefined *local_1c;
 bVar1 = false;
 if ((param_1 != '\0') || (DAT_0000d188 < 100)) {
  bVar1 = true;
 }
 bVar5 = sub_FFF54DC9();
 if (bVar1) {
  if (param_1 == '\0') {
   bVar7 = DAT_0000d188;
   bVar6 = DAT_0000d187;
  }
  else {
   bVar6 = sub_FFF5595C();
   bVar7 = sub_FFF559A9();
  }
  sub_FFF5BC41((undefined1 *)&local_3c,local_40,(uint)bVar6,(uint)bVar7);
  sub_FFF30F6A(auStack_38);
  sub_FFF30F76(abStack_28);
  sub_FFF30F81(abStack_24);
  sub_FFF54932(&local_1c,local_20);
  bVar11 = local_1c == (undefined *)0x0;
  if (bVar11) {
   local_20[0] = 0;
  }
  if (bVar5) goto LAB_fff311ba;
 }
 else {
  pbVar2 = abStack_28;
  for (iVar10 = 3; iVar10 != 0; iVar10 = iVar10 + -1) {
   *pbVar2 = 0x99;
   pbVar2 = pbVar2 + 1;
  }
  pbVar2 = abStack_24;
  for (iVar10 = 3; iVar10 != 0; iVar10 = iVar10 + -1) {
   *pbVar2 = 0x99;
   pbVar2 = pbVar2 + 1;
  }
  puVar3 = auStack_38;
  for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar3 = 0x20;
   puVar3 = puVar3 + 1;
  }
  local_3c = 0xffffffff;
  local_40[0] = 0xff;
  local_40[1] = 0xff;
  local_40[2] = 0xff;
  local_40[3] = 0xff;
  bVar5 = false;
 }
 local_1c = (undefined *)((int)&vec_Reset + 3);
 local_20[0] = 0xff;
 bVar11 = false;
LAB_fff311ba:
 DAT_0000b23c = 2;
 if (param_1 == '\0') {
  puVar3 = &DAT_0000b238;
  puVar9 = &aMem;
  for (iVar10 = 3; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar3 = *puVar9;
   puVar3 = puVar3 + 1;
   puVar9 = puVar9 + 1;
  }
 }
 bVar7 = DAT_0000b21b | 0x80;
 if ((bVar1) && (uVar4 = (uint)local_20[0], uVar4 != 0xff)) {
  if (bVar11) {
   DAT_0000b21b = DAT_0000b21b & 0xcf | 0xe0;
  }
  else {
   DAT_0000b21b = DAT_0000b21b & 0xcf | 0xd0;
  }
  bVar7 = DAT_0000b21b;
  if (DAT_0000c412 == '\x02') {
   DAT_0000b21c = (byte)((uVar4 + 8) % 0x10 << 4) | 8;
  }
  else if (DAT_0000c412 == '\0') {
   DAT_0000b21c = 0x10 - local_20[0] & 0xf;
  }
  else {
   DAT_0000b21c = (byte)((uVar4 & 0xf) << 4);
  }
 }
 DAT_0000b21b = bVar7;
 sub_FFF2F9C5(&DAT_0000b21d,(byte *)&local_3c,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_0000b227,local_40,DAT_0000c34d);
 uVar12 = 0x1289;
 sub_FFF2FAB3(&DAT_0000b232,(byte *)&local_3c,local_40);
 sub_FFF2FB0D(&DAT_0000b23d,local_1c,bVar5,DAT_0000c34e,CONCAT22(0x101,uVar12));
 puVar3 = &DAT_0000b24e;
 for (iVar10 = 0x13; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 if (bVar1) {
  cVar8 = sub_FFF2BE21();
  uVar4 = sub_FFF1B387((int)auStack_38,0x10,cVar8);
  if (uVar4 == 0) {
   DAT_0000b243._1_1_ = 1;
   sub_FFF310B5(&DAT_0000b24e,abStack_28,abStack_24);
   return;
  }
  DAT_0000b243._1_1_ = 0;
  puVar3 = &DAT_0000b24e;
  puVar9 = auStack_38;
  for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
   *puVar3 = *puVar9;
   puVar3 = puVar3 + 1;
   puVar9 = puVar9 + 1;
  }
  return;
 }
 DAT_0000b243._1_1_ = 0;
 return;
}

/* @@ 0xFFF312EB sub_FFF312EB | 697B | ghidra | callers(1): sub_FFF308DF */
void sub_FFF312EB(void)
{
 byte bVar1;
 bool bVar8;
 bool bVar9;
 undefined1 *puVar2;
 byte bVar10;
 byte *pbVar3;
 undefined1 *puVar4;
 undefined4 *puVar5;
 uint uVar6;
 char cVar11;
 char *pcVar7;
 undefined1 *puVar12;
 char *pcVar13;
 int iVar14;
 undefined *puVar15;
 bool bVar16;
 undefined2 uVar17;
 undefined1 auStack_84 [12];
 undefined1 auStack_78 [16];
 byte local_68 [20];
 byte abStack_54 [12];
 byte abStack_48 [4];
 byte abStack_44 [4];
 undefined4 auStack_40 [8];
 bVar8 = sub_FFF54DC9();
 bVar9 = sub_FFF48A01();
 puVar2 = auStack_84;
 if ((DAT_0000d189 != '\x01') && (bVar9 = false, DAT_0000d189 == '\x03')) {
  bVar9 = true;
 }
 for (iVar14 = 9; iVar14 != 0; iVar14 = iVar14 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 sub_FFF30F6A(auStack_78);
 if (bVar9 == false) {
  pbVar3 = abStack_48;
  for (iVar14 = 3; iVar14 != 0; iVar14 = iVar14 + -1) {
   *pbVar3 = 0x99;
   pbVar3 = pbVar3 + 1;
  }
  pbVar3 = abStack_44;
  for (iVar14 = 3; iVar14 != 0; iVar14 = iVar14 + -1) {
   *pbVar3 = 0x99;
   pbVar3 = pbVar3 + 1;
  }
  local_68[0] = 0xff;
  local_68[1] = 0xff;
  local_68[2] = 0xff;
  local_68[3] = 0xff;
  local_68[4] = 0xff;
  local_68[5] = 0xff;
  local_68[6] = 0xff;
  local_68[7] = 0xff;
  bVar8 = false;
  bVar10 = 0xff;
  bVar16 = false;
  puVar15 = (undefined *)((int)&vec_Reset + 3);
 }
 else {
  if (DAT_0000d189 == '\x01') {
   sub_FFF4A428((char *)local_68,&DAT_00000baa);
   sub_FFF4A49F((char *)(local_68 + 4),&DAT_00000bb3);
   puVar2 = auStack_84;
   puVar4 = &DAT_00000ba1;
   for (iVar14 = 9; iVar14 != 0; iVar14 = iVar14 + -1) {
    *puVar2 = *puVar4;
    puVar2 = puVar2 + 1;
    puVar4 = puVar4 + 1;
   }
   puVar15 = (undefined *)sub_FFF54DAC(0);
   uVar6 = 0;
  }
  else {
   sub_FFF5BCB1(abStack_54,local_68 + 8);
   sub_FFF4A428((char *)local_68,abStack_54);
   sub_FFF4A49F((char *)(local_68 + 4),local_68 + 8);
   puVar15 = (undefined *)sub_FFF54DAC(1);
   uVar6 = 1;
  }
  bVar10 = sub_FFF54DBB(uVar6);
  bVar16 = puVar15 == (undefined *)0x0;
  if (bVar16) {
   bVar10 = 0;
  }
  if (!bVar8) {
   puVar15 = (undefined *)((int)&vec_Reset + 3);
   bVar10 = 0xff;
  }
  bVar16 = bVar8 && bVar16;
  sub_FFF30F76(abStack_48);
  sub_FFF30F81(abStack_44);
 }
 puVar2 = auStack_84;
 DAT_0000b23c = 2;
 puVar4 = &DAT_0000b238;
 puVar12 = &aAlm;
 for (iVar14 = 3; iVar14 != 0; iVar14 = iVar14 + -1) {
  *puVar4 = *puVar12;
  puVar4 = puVar4 + 1;
  puVar12 = puVar12 + 1;
 }
 bVar1 = DAT_0000b21b | 0x80;
 if ((bVar9 != false) && (uVar6 = (uint)bVar10, uVar6 != 0xff)) {
  if (bVar16) {
   DAT_0000b21b = DAT_0000b21b & 0xcf | 0xe0;
  }
  else {
   DAT_0000b21b = DAT_0000b21b & 0xcf | 0xd0;
  }
  bVar1 = DAT_0000b21b;
  if (DAT_0000c412 == '\x02') {
   DAT_0000b21c = (byte)((uVar6 + 8) % 0x10 << 4) | 8;
  }
  else if (DAT_0000c412 == '\0') {
   DAT_0000b21c = 0x10 - bVar10 & 0xf;
  }
  else {
   DAT_0000b21c = (byte)((uVar6 & 0xf) << 4);
  }
 }
 DAT_0000b21b = bVar1;
 sub_FFF2F9C5(&DAT_0000b21d,local_68,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_0000b227,local_68 + 4,DAT_0000c34d);
 uVar17 = 0x14b7;
 sub_FFF2FAB3(&DAT_0000b232,local_68,local_68 + 4);
 sub_FFF2FB0D(&DAT_0000b23d,puVar15,bVar8,DAT_0000c34e,CONCAT22(0x101,uVar17));
 puVar4 = &DAT_fff9ecf1;
 puVar5 = auStack_40;
 bVar10 = 0xff;
 for (iVar14 = 0x20; iVar14 != 0; iVar14 = iVar14 + -1) {
  *(undefined1 *)puVar5 = *puVar4;
  puVar5 = (undefined4 *)((int)puVar5 + 1);
  puVar4 = puVar4 + 1;
 }
 if (DAT_0000d189 == '\0') {
  bVar10 = 0;
 }
 else if (DAT_0000d189 == '\x01') {
  bVar10 = 1;
 }
 else if (DAT_0000d189 == '\x02') {
  if (DAT_0000d18a == '\0') {
   bVar10 = 2;
  }
  else if (DAT_0000d18a == '\x01') {
   bVar10 = 3;
  }
 }
 puVar4 = &DAT_0000b24e;
 for (iVar14 = 0x13; iVar14 != 0; iVar14 = iVar14 + -1) {
  *puVar4 = 0x20;
  puVar4 = puVar4 + 1;
 }
 if (3 < bVar10) {
  if (DAT_0000d189 == '\x02') {
   DAT_0000b243._1_1_ = 3;
   DAT_0000b24e = DAT_0000d18a + '?';
   DAT_0000b24f = 0x3a;
   puVar2 = &DAT_0000b250;
   puVar4 = auStack_78;
   for (iVar14 = 0x10; iVar14 != 0; iVar14 = iVar14 + -1) {
    *puVar2 = *puVar4;
    puVar2 = puVar2 + 1;
    puVar4 = puVar4 + 1;
   }
   return;
  }
  cVar11 = sub_FFF2BE21();
  uVar6 = sub_FFF1B387((int)auStack_78,0x10,cVar11);
  if (uVar6 == 0) {
   DAT_0000b243._1_1_ = 1;
   sub_FFF310B5(&DAT_0000b24e,abStack_48,abStack_44);
   return;
  }
  DAT_0000b243._1_1_ = 0;
  puVar2 = &DAT_0000b24e;
  puVar4 = auStack_78;
  for (iVar14 = 0x10; iVar14 != 0; iVar14 = iVar14 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  return;
 }
 DAT_0000b243._1_1_ = 2;
 cVar11 = sub_FFF2BE7B();
 pcVar13 = (char *)auStack_40[(byte)(bVar10 * '\x02' + cVar11)];
 iVar14 = -1;
 pcVar7 = pcVar13;
 do {
  if (iVar14 == 0) break;
  cVar11 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  iVar14 = iVar14 + -1;
 } while (cVar11 != '\0');
 pcVar7 = &DAT_0000b24e;
 for (iVar14 = -2 - iVar14; iVar14 != 0; iVar14 = iVar14 + -1) {
  *pcVar7 = *pcVar13;
  pcVar7 = pcVar7 + 1;
  pcVar13 = pcVar13 + 1;
 }
 puVar4 = &DAT_0000b245;
 for (iVar14 = 9; iVar14 != 0; iVar14 = iVar14 + -1) {
  *puVar4 = *puVar2;
  puVar4 = puVar4 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF315A4 sub_FFF315A4 | 265B | ghidra | callers(0):  */
void sub_FFF315A4(void)
{
 bool bVar1;
 bool bVar2;
 undefined1 *puVar3;
 undefined *puVar4;
 undefined2 *puVar5;
 int iVar6;
 int iVar7;
 int iVar8;
 byte local_2c [12];
 sub_FFF2E6B7(&DAT_0000b302,DAT_0000c0d9 + -0x25);
 if (DAT_0000dd27 == '\x01') {
  bVar1 = sub_FFF54E36();
  bVar2 = sub_FFF49950();
  local_2c[8] = sub_FFF49930();
  iVar8 = 1;
  if (bVar2) {
   iVar8 = sub_FFF488FE();
  }
  sub_FFF54DF9((char *)local_2c,bVar1);
  sub_FFF54E12((char *)(local_2c + 4),bVar1);
  puVar3 = &DAT_000037fa;
  iVar7 = 0x24;
  iVar6 = 0;
  puVar5 = &DAT_0000b304;
  do {
   sub_FFF2E6B7(&DAT_0000b307 + iVar6,*(undefined2 *)(puVar3 + 4));
   *(undefined1 *)((int)puVar5 + 1) = puVar3[1];
   *(undefined1 *)(puVar5 + 1) = puVar3[3];
   *(undefined1 *)puVar5 = *puVar3;
   iVar6 = iVar6 + 5;
   puVar5 = (undefined2 *)((int)puVar5 + 5);
   puVar3 = puVar3 + 6;
   iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
  if (bVar2) goto LAB_fff3163c;
 }
 else {
  iVar8 = 1;
  local_2c[8] = '\0';
 }
 local_2c[0] = 0xff;
 local_2c[1] = 0xff;
 local_2c[2] = 0xff;
 local_2c[3] = 0xff;
 local_2c[4] = 0xff;
 local_2c[5] = 0xff;
 local_2c[6] = 0xff;
 local_2c[7] = 0xff;
LAB_fff3163c:
 puVar4 = (undefined *)0x7fffffff;
 if (iVar8 == 3) {
  puVar4 = (undefined *)sub_FFF48752();
 }
 sub_FFF1AD00(&DAT_0000b3b8,local_2c + 8,1);
 if (DAT_0000b3b8 == '0') {
  DAT_0000b3b8 = DAT_0000b3b9;
  DAT_0000b3b9 = ' ';
 }
 sub_FFF28053(&DAT_0000b3b8,'\x02','0','\x0f');
 sub_FFF2FE66(&DAT_0000b3ba,puVar4,DAT_0000c34e,'\x01');
 sub_FFF2F9C5(&DAT_0000b3c2,local_2c,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_0000b3cc,local_2c + 4,DAT_0000c34d);
 sub_FFF2501F(0,&DAT_0000b3d7);
 return;
}

/* @@ 0xFFF316AD sub_FFF316AD | 277B | ghidra | callers(3): sub_FFF0911D, sub_FFF38DB3, sub_FFF3BA63 | strings: All Memories; (No Group) */
void sub_FFF316AD(void)
{
 char cVar2;
 undefined1 *puVar1;
 bool bVar3;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 undefined1 auStack_28 [8];
 undefined1 auStack_20 [3];
 byte abStack_1d [3];
 undefined1 auStack_1a [18];
 cVar2 = sub_FFF2BE7B();
 puVar1 = &DAT_000009e2;
 for (iVar6 = 0x13; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if (DAT_0000d189 == '\0') {
  pcVar4 = "OFF";
 }
 else if (DAT_0000d189 == '\x01') {
  pcVar4 = &DAT_fff9eab1;
  if (cVar2 == '\0') {
   pcVar4 = "RX";
  }
 }
 else {
  if (DAT_0000d189 != '\x02') {
   if (DAT_0000d189 == '\x03') {
    sub_FFF55E08(auStack_28,DAT_0000d18a,(uint)DAT_0000d18b);
    DAT_000009df = 1;
    bVar3 = sub_FFF26150((int)auStack_1a,0x10);
    if (!bVar3) {
     puVar1 = &DAT_000009e2;
     puVar5 = auStack_1a;
     for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
      *puVar1 = *puVar5;
      puVar1 = puVar1 + 1;
      puVar5 = puVar5 + 1;
     }
     return;
    }
    DAT_000009df = 3;
    sub_FFF559E7(&DAT_000009e2,auStack_20,abStack_1d);
   }
   return;
  }
  if (DAT_0000d18a == 0) {
   pcVar4 = &DAT_fff9eac3;
   if (cVar2 == '\0') {
    pcVar4 = "All Memories";
   }
  }
  else {
   if (DAT_0000d18a != 1) {
    DAT_000009df = 2;
    DAT_000009e0._0_1_ = DAT_0000d18a + 0x3f;
    DAT_000009e0._1_1_ = 0x3a;
    sub_FFF5BBBF(0x9e2,DAT_0000d18a - 1);
    return;
   }
   pcVar4 = &DAT_fff9ead9;
   if (cVar2 == '\0') {
    pcVar4 = "(No Group)";
   }
  }
 }
 DAT_000009df = 0;
 sub_FFF1AB07(&DAT_000009e2,pcVar4);
 return;
}

/* @@ 0xFFF317C2 sub_FFF317C2 | 21B | ghidra | callers(0):  */
void sub_FFF317C2(void)
{
 sub_FFF540CC();
 sub_FFF2E6C3();
 DAT_0000b21e = 0;
 DAT_0000b284 = 0;
 return;
}

/* @@ 0xFFF317D7 sub_FFF317D7 | 7B | ghidra | callers(0):  */
void sub_FFF317D7(void)
{
 sub_FFF540CC();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF317DE sub_FFF317DE | 7B | ghidra | callers(0):  */
void sub_FFF317DE(void)
{
 sub_FFF56724();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF317E5 sub_FFF317E5 | 45B | ghidra | callers(0):  */
void sub_FFF317E5(void)
{
 char cVar1;
 char cVar2;
 cVar1 = (char)DAT_0000c0d9;
 cVar2 = sub_FFF4C749();
 if (cVar2 == '\0') {
  sub_FFF4C857();
  sub_FFF2E6C3();
  return;
 }
 sub_FFF2E6B7(&DAT_0000b217,(ushort)(byte)(cVar1 - 0x25));
 return;
}

/* @@ 0xFFF31812 sub_FFF31812 | 7B | ghidra | callers(0):  */
void sub_FFF31812(void)
{
 sub_FFF531B9();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF31819 sub_FFF31819 | 7B | ghidra | callers(1): sub_FFF3185E */
void sub_FFF31819(void)
{
 sub_FFF53DF6();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF31820 sub_FFF31820 | 62B | ghidra | callers(0):  */
void sub_FFF31820(void)
{
 char cVar1;
 sub_FFF2E6C3();
 cVar1 = sub_FFF5146C();
 DAT_0000b1fb._0_1_ = (byte)(cVar1 + 1U) / 10 + 0x30;
 DAT_0000b1fb._1_1_ = (byte)(cVar1 + 1U) % 10 + 0x30;
 if (DAT_0000b1fb._0_1_ == '0') {
  DAT_0000b1fb._0_1_ = '\x0f';
 }
 if (DAT_0000b1fb._1_1_ == '0') {
  DAT_0000b1fb._1_1_ = '\x0f';
 }
 return;
}

/* @@ 0xFFF3185E sub_FFF3185E | 54B | ghidra | callers(0):  | strings: DESTINATION */
void sub_FFF3185E(void)
{
 char cVar3;
 char *pcVar1;
 undefined4 *puVar2;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 sub_FFF31819();
 if ((DAT_0000aef9 & 0x80) != 0) {
  cVar3 = sub_FFF2BE7B();
  if (cVar3 == '\0') {
   pcVar1 = (char *)&DAT_0000b1fb;
   pcVar4 = "DESTINATION";
   for (iVar6 = 0xb; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar1 = *pcVar4;
    pcVar1 = pcVar1 + 1;
    pcVar4 = pcVar4 + 1;
   }
   return;
  }
  puVar2 = &DAT_0000b1fb;
  puVar5 = &DAT_fff9eaf4;
  for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
   *(undefined1 *)puVar2 = *puVar5;
   puVar2 = (undefined4 *)((int)puVar2 + 1);
   puVar5 = puVar5 + 1;
  }
 }
 return;
}

/* @@ 0xFFF31894 sub_FFF31894 | 54B | ghidra | callers(0):  | strings: DESTINATION */
void sub_FFF31894(void)
{
 char cVar3;
 char *pcVar1;
 undefined4 *puVar2;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 sub_FFF2E6C3();
 if ((DAT_0000aef9 & 0x80) != 0) {
  cVar3 = sub_FFF2BE7B();
  if (cVar3 == '\0') {
   pcVar1 = (char *)&DAT_0000b1fb;
   pcVar4 = "DESTINATION";
   for (iVar6 = 0xb; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar1 = *pcVar4;
    pcVar1 = pcVar1 + 1;
    pcVar4 = pcVar4 + 1;
   }
   return;
  }
  puVar2 = &DAT_0000b1fb;
  puVar5 = &DAT_fff9eaf4;
  for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
   *(undefined1 *)puVar2 = *puVar5;
   puVar2 = (undefined4 *)((int)puVar2 + 1);
   puVar5 = puVar5 + 1;
  }
 }
 return;
}

/* @@ 0xFFF318CA sub_FFF318CA | 3B | ghidra | callers(0):  */
void sub_FFF318CA(void)
{
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF318CD sub_FFF318CD | 3B | ghidra | callers(0):  */
void sub_FFF318CD(void)
{
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF318D0 sub_FFF318D0 | 151B | ghidra | callers(0):  | strings: MEMORY; (No Group); GROUP */
void sub_FFF318D0(void)
{
 uint uVar1;
 char cVar2;
 char cVar3;
 int iVar4;
 char *pcVar5;
 sub_FFF2E6C3();
 cVar2 = sub_FFF2BE7B();
 cVar3 = sub_FFF55953();
 if (cVar3 == '\x02') {
  pcVar5 = &DAT_fff9eb02;
  if (cVar2 == '\0') {
   pcVar5 = "MEMORY";
  }
 }
 else {
  cVar3 = sub_FFF5595C();
  if (cVar3 != '\0') {
   cVar3 = sub_FFF5595C();
   if (cVar2 == '\0') {
    pcVar5 = "GROUP";
   }
   else {
    pcVar5 = &DAT_fff9eb11;
   }
   sub_FFF1AB07((char *)&DAT_0000b1fb,pcVar5);
   iVar4 = -1;
   do {
    if (iVar4 == 0) break;
    cVar2 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    iVar4 = iVar4 + -1;
   } while (cVar2 != '\0');
   uVar1 = -iVar4 - 2U & 0xff;
   *(undefined1 *)((int)&DAT_0000b1fb + uVar1) = 0x20;
   *(char *)((int)&DAT_0000b1fb + (uVar1 + 1 & 0xff)) = cVar3 + '@';
   return;
  }
  pcVar5 = &DAT_fff9ead9;
  if (cVar2 == '\0') {
   pcVar5 = "(No Group)";
  }
 }
 sub_FFF1AB07((char *)&DAT_0000b1fb,pcVar5);
 return;
}

/* @@ 0xFFF31967 sub_FFF31967 | 20B | ghidra | callers(0):  */
void sub_FFF31967(void)
{
 sub_FFF31981();
 sub_FFF2E6C3();
 DAT_0000b21e = 0;
 DAT_0000b284 = 0;
 return;
}

/* @@ 0xFFF3197B sub_FFF3197B | 6B | ghidra | callers(0):  */
void sub_FFF3197B(void)
{
 sub_FFF31981();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF31981 sub_FFF31981 | 194B | ghidra | callers(2): sub_FFF31967, sub_FFF3197B | strings: (No Group) */
void sub_FFF31981(void)
{
 undefined1 *puVar1;
 char cVar2;
 undefined1 *puVar3;
 char *pcVar4;
 int iVar5;
 puVar1 = &DAT_00000904;
 for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000904;
 puVar3 = &DAT_0000f1f9;
 for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 DAT_000009c6 = 4;
 sub_FFF2F9C5(&DAT_000009c7,&DAT_0000f1eb,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_000009a5,(byte *)&DAT_0000f1ef,DAT_0000c34d);
 puVar1 = &DAT_000009e2;
 for (iVar5 = 0x13; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if (DAT_0000f209 == '\0') {
  cVar2 = sub_FFF2BE7B();
  pcVar4 = &DAT_fff9ead9;
  if (cVar2 == '\0') {
   pcVar4 = "(No Group)";
  }
  DAT_000009df = 5;
  sub_FFF1AB07(&DAT_000009e2,pcVar4);
  return;
 }
 DAT_000009e0._0_1_ = DAT_0000f209 + '@';
 DAT_000009df = 4;
 DAT_000009e0._1_1_ = 0x20;
 puVar1 = &DAT_000009e2;
 puVar3 = &DAT_0000f20a;
 for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF31A43 sub_FFF31A43 | 51B | ghidra | callers(0):  */
void sub_FFF31A43(void)
{
 byte *pbVar1;
 byte bVar3;
 undefined4 *puVar2;
 undefined1 *puVar4;
 int iVar5;
 uint uVar6;
 byte abStack_10 [4];
 byte abStack_c [12];
 pbVar1 = abStack_10;
 puVar4 = &DAT_fff9ed11;
 for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pbVar1 = *puVar4;
  pbVar1 = pbVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 sub_FFF2E6C3();
 if ((DAT_0000aef9 & 0x80) != 0) {
  bVar3 = sub_FFF2BE7B();
  puVar4 = *(undefined1 **)(abStack_c + (uint)bVar3 * 8 + -4);
  puVar2 = &DAT_0000b1fb;
  for (uVar6 = (uint)abStack_c[(uint)bVar3 * 8]; uVar6 != 0; uVar6 = uVar6 - 1) {
   *(undefined1 *)puVar2 = *puVar4;
   puVar2 = (undefined4 *)((int)puVar2 + 1);
   puVar4 = puVar4 + 1;
  }
 }
 return;
}

/* @@ 0xFFF31A76 sub_FFF31A76 | 3B | ghidra | callers(0):  */
void sub_FFF31A76(void)
{
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF31A79 sub_FFF31A79 | 139B | ghidra | callers(1): sub_FFF31B15 */
void sub_FFF31A79(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 byte *pbVar5;
 char acStack_14 [8];
 pbVar5 = &DAT_0000af7c;
 if (DAT_0000c0d9 == 0xaa) {
  pbVar5 = &DAT_0000d17b;
 }
 puVar1 = &DAT_000009a5;
 for (iVar4 = 0x2c; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_000009a5 = 4;
 sub_FFF2F9C5(&DAT_000009a6,pbVar5,DAT_0000c34d);
 sub_FFF2FA3C(&DAT_000009b0,pbVar5 + 4,DAT_0000c34d);
 sub_FFF2FE66(acStack_14,*(undefined **)(pbVar5 + 8),DAT_0000c34e,'\x01');
 pcVar2 = acStack_14;
 pcVar3 = acStack_14;
 if ((*(int *)(pbVar5 + 8) < 0) || (*(int *)(pbVar5 + 8) == 0x7fffffff)) {
  puVar1 = &DAT_000009d1;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *pcVar2;
   puVar1 = puVar1 + 1;
   pcVar2 = pcVar2 + 1;
  }
  return;
 }
 puVar1 = &DAT_000009d2;
 for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *pcVar3;
  puVar1 = puVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 DAT_000009d1 = 4;
 return;
}

/* @@ 0xFFF31B04 sub_FFF31B04 | 17B | ghidra | callers(0):  */
void sub_FFF31B04(void)
{
 sub_FFF31B15();
 DAT_0000b21e = 0;
 DAT_0000b284 = 0;
 return;
}

/* @@ 0xFFF31B15 sub_FFF31B15 | 6B | ghidra | callers(1): sub_FFF31B04 */
void sub_FFF31B15(void)
{
 sub_FFF31A79();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF31B1B sub_FFF31B1B | 125B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF31B1B(void)
{
 uint uVar1;
 char cVar2;
 undefined **ppuVar3;
 uVar1 = (uint)DAT_0000341e;
 ppuVar3 = &PTR_DAT_fff81d1c + uVar1 * 8;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 cVar2 = (&DAT_fff81d38)[uVar1 * 0x20];
 if (cVar2 == '\x05') {
  sub_FFF31E34(&DAT_0000b219,7,ppuVar3);
 }
 else if (cVar2 == '\x06') {
  sub_FFF31E7F(&DAT_0000b219,7,ppuVar3);
 }
 else if (cVar2 == '\a') {
  sub_FFF31EE6(&DAT_0000b219,7,ppuVar3);
 }
 else if (cVar2 == '\b') {
  sub_FFF31F25(&DAT_0000b219,7,ppuVar3);
 }
 else if (cVar2 == '\t') {
  sub_FFF31FD3(&DAT_0000b219,7,ppuVar3);
 }
 sub_FFF2501F(0,(undefined1 *)((int)&DAT_0000b21f + 1));
 return;
}

/* @@ 0xFFF31B98 sub_FFF31B98 | 127B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF31B98(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 undefined **ppuVar4;
 uVar1 = (uint)DAT_0000341e;
 ppuVar4 = &PTR_DAT_fff81d1c + uVar1 * 8;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 cVar2 = (&DAT_fff81d38)[uVar1 * 0x20];
 if (cVar2 == '\n') {
  sub_FFF321D3(0xb217,ppuVar4);
 }
 else if (cVar2 == '\v') {
  sub_FFF322B1(0xb217,ppuVar4);
 }
 else if (cVar2 == '\f') {
  sub_FFF32378(0xb217,ppuVar4);
 }
 else if (cVar2 == '\r') {
  sub_FFF324C6(0xb217,DAT_0000341e);
 }
 uVar3 = sub_FFF2C42E(DAT_0000341e);
 DAT_0000b219 = (undefined1)uVar3;
 DAT_0000b226 = (char)DAT_00003420 + '\x01';
 sub_FFF2501F(0,&DAT_0000b227);
 if ((DAT_0000b227 == '\x05') || (DAT_0000b227 == '\x06')) {
  DAT_0000b226 = '\0';
 }
 return;
}

/* @@ 0xFFF31C17 sub_FFF31C17 | 96B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF31C17(void)
{
 uint uVar1;
 uVar1 = (uint)DAT_0000341e;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 if ((&DAT_fff81d38)[uVar1 * 0x20] == '\x0e') {
  sub_FFF32554(0xb217,DAT_0000341e);
 }
 else if ((&DAT_fff81d38)[uVar1 * 0x20] == '\x0f') {
  sub_FFF326D1(0xb217,DAT_0000341e);
 }
 DAT_0000b228 = (char)DAT_00003420 + '\x01';
 sub_FFF2501F(0,&DAT_0000b229);
 if (((DAT_0000b229 == '\a') || (DAT_0000b229 == '\b')) || (DAT_0000b229 == '\t')) {
  DAT_0000b228 = '\0';
 }
 return;
}

/* @@ 0xFFF31C77 sub_FFF31C77 | 69B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF31C77(void)
{
 uint uVar1;
 uVar1 = (uint)DAT_0000341e;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 if ((&DAT_fff81d38)[uVar1 * 0x20] == '\x03') {
  sub_FFF3205F(0xb217,&PTR_DAT_fff81d1c + uVar1 * 8);
 }
 else if ((&DAT_fff81d38)[uVar1 * 0x20] == '\x04') {
  sub_FFF32117(0xb217,&PTR_DAT_fff81d1c + uVar1 * 8);
 }
 sub_FFF2501F(0,&DAT_0000b21e);
 return;
}

/* @@ 0xFFF31CBC sub_FFF31CBC | 194B | ghidra | callers(1): sub_FFF2F4CF | strings: (No Group) */
void sub_FFF31CBC(void)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 char *pcVar4;
 char cVar5;
 int iVar6;
 uint uVar7;
 char *pcVar8;
 undefined1 *puVar9;
 int iVar10;
 char *pcVar11;
 uVar2 = (uint)DAT_0000341e;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 uVar7 = 0;
 iVar10 = 0;
 puVar9 = &DAT_0000b21d;
 pcVar8 = &DAT_0000b21e;
 do {
  uVar3 = (uint)DAT_00003422;
  pcVar11 = (char *)((int)&DAT_0000b21f + iVar10 + 1);
  pcVar4 = pcVar11;
  for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar4 = ' ';
   pcVar4 = pcVar4 + 1;
  }
  uVar1 = uVar3 + uVar7 & 0xff;
  if (uVar1 <= (byte)(&DAT_fff81d2c)[uVar2 * 0x20]) {
   if (uVar1 == 0) {
    *puVar9 = 0;
    cVar5 = sub_FFF2BE7B();
    pcVar4 = &DAT_fff9ead9;
    if (cVar5 == '\0') {
     pcVar4 = "(No Group)";
    }
    sub_FFF1AB07(pcVar11,pcVar4);
   }
   else {
    *puVar9 = 1;
    *pcVar8 = (char)(uVar3 + uVar7) + '@';
    pcVar8[1] = ':';
    sub_FFF559D5(pcVar11,uVar7);
   }
  }
  uVar7 = uVar7 + 1;
  iVar10 = iVar10 + 0x13;
  pcVar8 = pcVar8 + 0x13;
  puVar9 = puVar9 + 0x13;
 } while ((int)uVar7 < 4);
 sub_FFF2E667(&DAT_0000b219,&DAT_0000b21b,&DAT_0000b269);
 sub_FFF2501F(0,&DAT_0000b26a);
 if ((((DAT_0000b26a == '\x01') || (DAT_0000b26a == '\x02')) || (DAT_0000b26a == '\x03')) ||
  (DAT_0000b26a == '\x04')) {
  DAT_0000b269 = 0;
  return;
 }
 return;
}

/* @@ 0xFFF31D7E sub_FFF31D7E | 182B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF31D7E(void)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 char *pcVar4;
 int iVar5;
 int iVar6;
 uVar2 = (uint)DAT_0000341e;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 iVar5 = 0;
 iVar6 = 0;
 pcVar4 = &DAT_0000b21d;
 do {
  uVar3 = (uint)DAT_00003422 + iVar5 + 1;
  uVar1 = uVar3 & 0xff;
  if (uVar1 <= (byte)(&DAT_fff81d2c)[uVar2 * 0x20] + 1) {
   *pcVar4 = (char)(uVar1 / 10) + '0';
   pcVar4[1] = (char)uVar3 + (char)(uVar1 / 10) * -10 + '0';
   pcVar4[2] = ':';
   if (*pcVar4 == '0') {
    *pcVar4 = '\x0f';
   }
   if (pcVar4[1] == '0') {
    pcVar4[1] = '\x0f';
   }
   sub_FFF50945((undefined1 *)((int)&DAT_0000b21f + iVar6 + 1),uVar1 - 1 & 0xff);
  }
  iVar5 = iVar5 + 1;
  iVar6 = iVar6 + 0x13;
  pcVar4 = pcVar4 + 0x13;
 } while (iVar5 < 4);
 sub_FFF2E667(&DAT_0000b219,&DAT_0000b21b,&DAT_0000b269);
 sub_FFF2501F(0,&DAT_0000b26a);
 if ((((DAT_0000b26a == '\x01') || (DAT_0000b26a == '\x02')) || (DAT_0000b26a == '\x03')) ||
  (DAT_0000b26a == '\x04')) {
  DAT_0000b269 = 0;
  return;
 }
 return;
}

/* @@ 0xFFF31E34 sub_FFF31E34 | 75B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF31B1B */
void sub_FFF31E34(char *param_1,uint param_2,undefined4 *param_3)
{
 char *pcVar1;
 uint uVar2;
 undefined1 uVar3;
 undefined1 auStack_10 [4];
 pcVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 uVar3 = 0x4f;
 sub_FFF1A9E2(auStack_10,(uint)*(ushort *)*param_3);
 sub_FFF25044(auStack_10,param_1,1,'\x02',CONCAT22(0x200,CONCAT11(2,uVar3)));
 uVar2 = sub_FFF1B36A((int)param_1,param_2 & 0xff);
 sub_FFF28053(param_1,(char)uVar2,' ','\x04');
 return;
}

/* @@ 0xFFF31E7F sub_FFF31E7F | 103B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF31B1B */
void sub_FFF31E7F(char *param_1,uint param_2,undefined4 *param_3)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 undefined2 uVar6;
 undefined1 local_10 [4];
 pcVar2 = param_1;
 for (uVar4 = param_2 & 0xff; uVar4 != 0; uVar4 = uVar4 - 1) {
  *pcVar2 = ' ';
  pcVar2 = pcVar2 + 1;
 }
 uVar6 = 0x1e98;
 uVar4 = sub_FFF1A9C9((uint)*(byte *)*param_3);
 local_10[0] = (undefined1)uVar4;
 sub_FFF2507E(local_10,param_1,1,'\x02',CONCAT22(0x106,uVar6));
 pcVar2 = "sec";
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_1 + 2;
 pcVar3 = "sec";
 for (iVar5 = -2 - iVar5; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar3;
  pcVar2 = pcVar2 + 1;
  pcVar3 = pcVar3 + 1;
 }
 uVar4 = sub_FFF1B36A((int)param_1,param_2 & 0xff);
 sub_FFF28053(param_1,(char)uVar4,' ','\x04');
 return;
}

/* @@ 0xFFF31EE6 sub_FFF31EE6 | 63B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF31B1B | strings: 1:1: */
void sub_FFF31EE6(char *param_1,uint param_2,undefined4 *param_3)
{
 char *pcVar1;
 uint uVar2;
 undefined1 uVar3;
 undefined1 local_c [4];
 pcVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 sub_FFF1AB07(param_1,"1:1:");
 uVar3 = 9;
 uVar2 = sub_FFF1A9C9((uint)*(byte *)*param_3);
 local_c[0] = (undefined1)uVar2;
 sub_FFF25044(local_c,param_1 + 4,1,'\x01',CONCAT22(0x101,CONCAT11(6,uVar3)));
 return;
}

/* @@ 0xFFF31F25 sub_FFF31F25 | 174B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF31B1B | strings:  --:-- */
void sub_FFF31F25(char *param_1,uint param_2,undefined4 *param_3)
{
 char *pcVar1;
 uint uVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 short sVar6;
 undefined1 uVar7;
 undefined1 local_14;
 undefined1 local_13;
 sVar6 = *(short *)*param_3;
 uVar2 = param_2 & 0xff;
 pcVar1 = param_1;
 for (uVar4 = uVar2; uVar4 != 0; uVar4 = uVar4 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 if (sVar6 == 0x7fff) {
  pcVar3 = " --:--";
  pcVar1 = param_1;
  for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar1 = *pcVar3;
   pcVar1 = pcVar1 + 1;
   pcVar3 = pcVar3 + 1;
  }
  uVar4 = sub_FFF1B36A((int)param_1,uVar2);
  sub_FFF28053(param_1,(char)uVar4,'-','\x14');
 }
 else {
  if (sVar6 == 0) {
   *param_1 = '\x12';
  }
  else if (sVar6 < 1) {
   *param_1 = '\x14';
   sVar6 = -sVar6;
  }
  else {
   *param_1 = '+';
  }
  uVar4 = sub_FFF1A9C9((int)(short)(sVar6 * 5) / 0x3c & 0xff);
  local_14 = (undefined1)uVar4;
  uVar7 = 0x9c;
  uVar4 = sub_FFF1A9C9((int)(short)(sVar6 * 5) % 0x3c & 0xff);
  local_13 = (undefined1)uVar4;
  sub_FFF25044(&local_14,param_1 + 1,1,'\x02',CONCAT22(0x201,CONCAT11(6,uVar7)));
  param_1[3] = ':';
 }
 uVar2 = sub_FFF1B36A((int)param_1,uVar2);
 sub_FFF28053(param_1,(char)uVar2,' ','\x04');
 return;
}

/* @@ 0xFFF31FD3 sub_FFF31FD3 | 38B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF31B1B */
void sub_FFF31FD3(undefined1 *param_1,uint param_2,undefined4 *param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined2 in_stack_fffffff6;
 puVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF2507E(*param_3,param_1,1,'\x02',CONCAT22(5,in_stack_fffffff6));
 param_1[2] = 0x68;
 return;
}

