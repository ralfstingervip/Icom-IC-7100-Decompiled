/* @@ 0xFFF33682 sub_FFF33682 | 1010B | ghidra | callers(1): sub_FFF268D9 */
void sub_FFF33682(void)
{
 undefined1 *puVar1;
 uint uVar2;
 char cVar3;
 undefined1 *puVar4;
 int iVar5;
 char *pcVar6;
 byte bVar9;
 char *pcVar7;
 undefined2 *puVar8;
 byte *pbVar10;
 if (DAT_0000af7b == '\0') {
  bVar9 = 4;
  DAT_0000b43f = DAT_0000af7a + 1;
 }
 else {
  cVar3 = sub_FFF3360D();
  iVar5 = (int)cVar3;
  DAT_0000b43f = DAT_0000af7a + 1;
  bVar9 = DAT_0000af7a;
  if (((iVar5 == 0) || (iVar5 == 1)) || (iVar5 == 6)) {
   if (1 < DAT_0000af7a) {
LAB_fff336c2:
    bVar9 = 4;
   }
  }
  else if ((iVar5 == 2) || (iVar5 == 5)) {
   if (2 < DAT_0000af7a) goto LAB_fff336c2;
  }
  else if ((iVar5 == 4) && (bVar9 = DAT_0000b43f, DAT_0000af7a < 2)) {
   bVar9 = DAT_0000af7a;
  }
  DAT_0000af7b = (&DAT_fff9c976)[iVar5] + -1;
 }
 DAT_0000b440 = DAT_0000af7b + '\x01';
 if (bVar9 == 0) {
  _DAT_0000b441 = _DAT_0000b441 & 0xff;
  puVar1 = &DAT_0000b443;
  for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b44d;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b456;
  for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b45b;
  for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b465;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  sub_FFF33178(&DAT_0000b443,&DAT_000021a8,10);
  pcVar7 = &DAT_000021b3;
  pcVar6 = &DAT_0000b44d;
  iVar5 = 6;
  do {
   *pcVar6 = *pcVar7;
   if (*pcVar7 == ' ') break;
   pcVar6 = pcVar6 + 1;
   pcVar7 = pcVar7 + 1;
   iVar5 = iVar5 + -1;
  } while (iVar5 != 0);
  DAT_0000b454 = DAT_000021ba;
  sub_FFF33178(&DAT_0000b456,&DAT_00002206,5);
  iVar5 = sub_FFF7B5FB((char *)&DAT_000021ba,"RX",2);
  if (iVar5 == 0) {
   _DAT_0000b441 = (ushort)DAT_0000b441 << 8;
  }
  else {
   _DAT_0000b441 = CONCAT11(DAT_0000b441,1);
  }
  sub_FFF33178(&DAT_0000b45b,&DAT_000021bd,10);
  DAT_0000b45f = 0x2f;
  DAT_0000b462 = 0x2f;
  sub_FFF33178(&DAT_0000b465,&DAT_000021c8,8);
  if (DAT_0000b465 == '\x0f') {
   DAT_0000b465 = '\x04';
  }
  goto LAB_fff33a69;
 }
 if (bVar9 == 1) {
  _DAT_0000b441 = 0x100;
  puVar1 = &DAT_0000b443;
  pcVar6 = &DAT_000021d1;
  pbVar10 = &DAT_000021ea;
  for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b44d;
  for (iVar5 = 0xb; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b458;
  for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b45e;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
LAB_fff33949:
  sub_FFF33411(0xb43f,pcVar6,pbVar10);
  goto LAB_fff33a69;
 }
 if (bVar9 == 2) {
  DAT_0000b441 = 2;
  iVar5 = sub_FFF7B5FB((char *)&DAT_000021ba,"RX",2);
  if (iVar5 == 0) {
   _DAT_0000b441 = (ushort)DAT_0000b441 << 8;
  }
  else {
   _DAT_0000b441 = CONCAT11(DAT_0000b441,1);
  }
  puVar1 = &DAT_0000b456;
  for (iVar5 = 0xd; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b444;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b476;
  for (iVar5 = 0xd; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b464;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b476;
  puVar4 = &DAT_000021f4;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar4;
   puVar1 = puVar1 + 1;
   puVar4 = puVar4 + 1;
  }
  if (DAT_000021fd == '/') {
   sub_FFF57AB7(&DAT_0000b456,&DAT_000021fd);
  }
  else {
   puVar1 = &DAT_0000b456;
   puVar4 = &DAT_000021fd;
   for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar1 = *puVar4;
    puVar1 = puVar1 + 1;
    puVar4 = puVar4 + 1;
   }
  }
  puVar1 = &DAT_0000b444;
  puVar4 = &DAT_00002270;
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar4;
   puVar1 = puVar1 + 1;
   puVar4 = puVar4 + 1;
  }
  puVar1 = &DAT_0000b464;
  puVar4 = &DAT_00002260;
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar4;
   puVar1 = puVar1 + 1;
   puVar4 = puVar4 + 1;
  }
  uVar2 = sub_FFF1B36A(0xb456,0xd);
  sub_FFF28053(&DAT_0000b456,(char)uVar2,'-','\x14');
  uVar2 = sub_FFF1B36A(0xb476,0xd);
  sub_FFF28053(&DAT_0000b476,(char)uVar2,'-','\x14');
  uVar2 = sub_FFF1B36A(0xb444,0x12);
  sub_FFF28053(&DAT_0000b444,(char)uVar2,'-','\x14');
  uVar2 = sub_FFF1B36A(0xb464,0x12);
  sub_FFF28053(&DAT_0000b464,(char)uVar2,'-','\x14');
  goto LAB_fff33a69;
 }
 if (bVar9 == 3) {
  _DAT_0000b441 = 0x101;
  puVar1 = &DAT_0000b443;
  pcVar6 = &DAT_0000220c;
  pbVar10 = &DAT_00002225;
  for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b44d;
  for (iVar5 = 0xb; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b458;
  for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000b45e;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  goto LAB_fff33949;
 }
 if (bVar9 != 4) goto LAB_fff33a69;
 _DAT_0000b441 = CONCAT11(3,DAT_0000b442);
 puVar1 = &DAT_0000b442;
 for (iVar5 = 0x13; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = (undefined1 *)((int)&DAT_0000b454 + 1);
 for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b45b;
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b465;
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 pcVar6 = &DAT_00002230;
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar3 = *pcVar6;
  pcVar6 = pcVar6 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar3 != '\0');
 uVar2 = 0xfffffffaU - iVar5 & 0xff;
 puVar1 = &DAT_0000b442;
 puVar4 = &DAT_00002230;
 for (uVar2 = (uint)(0x13 < uVar2) * 0x13 + (0x13 >= uVar2) * uVar2 & 0xff; uVar2 != 0;
   uVar2 = uVar2 - 1) {
  *puVar1 = *puVar4;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 iVar5 = 0;
 uVar2 = DAT_00002248 >> 10;
 if (0x3ff < uVar2) {
  uVar2 = DAT_00002248 >> 0x14;
  iVar5 = 1;
  if (0x3ff < uVar2) {
   uVar2 = DAT_00002248 >> 0x1e;
   iVar5 = 2;
  }
 }
 if (uVar2 == 0) {
  uVar2 = 1;
 }
 cVar3 = sub_FFF330C1((char *)((int)&DAT_0000b454 + 1),uVar2);
 if (iVar5 == 0) {
  puVar8 = &aKb;
LAB_fff33a04:
  *(undefined2 *)((int)&DAT_0000b454 + cVar3 + 1) = *puVar8;
 }
 else {
  if (iVar5 == 1) {
   puVar8 = &aMb;
   goto LAB_fff33a04;
  }
  if (iVar5 == 2) {
   puVar8 = &aGb;
   goto LAB_fff33a04;
  }
 }
 _DAT_0000b45b = 0x320f;
 sub_FFF3314A(0xb45d,(uint)DAT_0000225a,2);
 DAT_0000b45f = 0x2f;
 sub_FFF3314A(0xb460,(uint)DAT_00002259,2);
 DAT_0000b462 = 0x2f;
 sub_FFF3314A(0xb463,(uint)DAT_00002258,2);
 sub_FFF3314A(0xb465,(uint)DAT_00002256,2);
 if (DAT_0000b465 == '\x0f') {
  DAT_0000b465 = '\x04';
 }
 DAT_0000b467 = 0x3a;
 sub_FFF3314A(0xb468,(uint)DAT_00002255,2);
 DAT_0000b46a = 0x3a;
 sub_FFF3314A(0xb46b,(uint)DAT_00002254,2);
LAB_fff33a69:
 sub_FFF2501F(2,&DAT_0000b483);
 return;
}

/* @@ 0xFFF33A74 sub_FFF33A74 | 555B | ghidra | callers(0):  | strings: RPT: */
void sub_FFF33A74(void)
{
 ushort uVar3;
 undefined2 uVar4;
 undefined2 *puVar1;
 bool bVar5;
 char cVar6;
 undefined1 *puVar2;
 undefined1 *puVar7;
 int iVar8;
 uint uVar9;
 uint uVar10;
 uint local_20;
 uint local_1c;
 undefined2 local_18;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 uVar9 = (uint)DAT_00001aee;
 local_18 = DAT_00001aee + 1;
 uVar3 = sub_FFF6BDFF();
 if ((uint)uVar3 < uVar9 + 1) {
  local_18 = sub_FFF6BDFF();
 }
 DAT_0000b21a = local_18._0_1_;
 DAT_0000b219 = (undefined1)local_18;
 uVar4 = sub_FFF6BDFF();
 local_18._0_1_ = (undefined1)((ushort)uVar4 >> 8);
 DAT_0000b21c = local_18._0_1_;
 local_18._1_1_ = (undefined1)uVar4;
 DAT_0000b21b = (undefined1)local_18;
 local_18 = uVar4;
 if ((DAT_00011ad8 & 0x80) != 0) {
  iVar8 = sub_FFF61D24(&DAT_00001b0c);
  if (iVar8 == 0) {
   DAT_0000b21d = 1;
   sub_FFF6BC31(&DAT_0000b21e,0x13);
  }
  else {
   DAT_0000b21d = 0;
   sub_FFF33178(&DAT_0000b21e,&DAT_00001b21,10);
   DAT_0000b222 = 0x2f;
   DAT_0000b225 = 0x2f;
   sub_FFF33178(&DAT_0000b228,&DAT_00001b2c,8);
   if (DAT_0000b228 == '\x0f') {
    DAT_0000b228 = '\x04';
   }
   puVar2 = &DAT_0000b230;
   for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   sub_FFF33178(&DAT_0000b230,&DAT_00001b0c,10);
   puVar2 = &DAT_0000b23b;
   for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   puVar1 = &DAT_0000b241;
   for (iVar8 = 2; iVar8 != 0; iVar8 = iVar8 + -1) {
    *(undefined1 *)puVar1 = 0x20;
    puVar1 = (undefined2 *)((int)puVar1 + 1);
   }
   puVar2 = &DAT_0000b23b;
   puVar7 = &DAT_00001b17;
   for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar2 = puVar2 + 1;
    puVar7 = puVar7 + 1;
   }
   DAT_0000b241 = DAT_00001b1e;
   DAT_0000b25a = 0;
   puVar2 = &DAT_0000b256;
   for (iVar8 = 4; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   puVar2 = &DAT_0000b26d;
   for (iVar8 = 0xd; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   puVar2 = &DAT_0000b25b;
   for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   bVar5 = sub_FFF61D8C(&DAT_00001b58);
   if (bVar5) {
    _DAT_0000b256 = 0x5250543a;
    puVar2 = &DAT_0000b26d;
    puVar7 = &DAT_00001b58;
    for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
     *puVar2 = *puVar7;
     puVar2 = puVar2 + 1;
     puVar7 = puVar7 + 1;
    }
    if ((DAT_00011ad9 != -1) && (bVar5 = sub_FFF26150(0x11ad9,0x10), !bVar5)) {
     cVar6 = sub_FFF2BE21();
     uVar9 = sub_FFF1B387(0x11ad9,0x10,cVar6);
     puVar7 = &DAT_00011ad9;
     puVar2 = &DAT_0000b25b;
     for (; uVar9 != 0; uVar9 = uVar9 - 1) {
      *puVar2 = *puVar7;
      puVar2 = puVar2 + 1;
      puVar7 = puVar7 + 1;
     }
     DAT_0000b25a = 1;
    }
   }
  }
 }
 if ((DAT_00011ad8 & 0x80) == 0) {
  DAT_0000b243 = 0;
 }
 else if ((DAT_00001ab9 == '\x01') ||
     (((DAT_00001ab9 == '\x03' || (DAT_00001ab9 == '\x04')) && ((DAT_00001ad0 & 8) != 0)))) {
  DAT_0000b243 = 0x102;
 }
 else {
  DAT_0000b243 = 1;
 }
 puVar2 = &DAT_0000b246;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b24e;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 if ((DAT_00011ad8 & 0x80) == 0) {
  return;
 }
 sub_FFF67817(&local_1c,(int *)&local_20);
 uVar9 = local_1c / 100;
 uVar10 = (uVar9 >> 1) + local_20;
 if (uVar9 != 0) {
  uVar10 = uVar10 / uVar9;
 }
 DAT_0000b245 = (undefined1)uVar10;
 sub_FFF6BF31(&local_1c,&local_20);
 local_1c = local_1c / 8000 >> 1;
 local_20 = local_20 / 8000 >> 1;
 if (local_1c == 0) {
  local_1c = 1;
 }
 sub_FFF32E6D(&DAT_0000b246,local_20,8);
 sub_FFF32E6D(&DAT_0000b24e,local_1c,8);
 sub_FFF2501F(0,&DAT_0000b27a);
 return;
}

/* @@ 0xFFF33C9F sub_FFF33C9F | 502B | ghidra | callers(0):  | strings: (T ); DV Auto Reply Voice; -:--  */
void sub_FFF33C9F(void)
{
 bool bVar1;
 undefined1 *puVar2;
 char cVar5;
 char *pcVar3;
 int iVar4;
 undefined1 *puVar6;
 char *pcVar7;
 int iVar8;
 uint uVar9;
 undefined *puVar10;
 uint uVar11;
 undefined4 uVar12;
 uint local_28;
 uint local_24;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 if (DAT_0000c0d9 == 0x38) {
  DAT_0000b1fb = CONCAT22(0x2854,CONCAT11(DAT_00011c46 + 0x31,0x29));
 }
 puVar2 = &DAT_0000b219;
 for (iVar8 = 0x13; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b22f;
 for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b234;
 for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 if (DAT_0000c0d9 == 0x38) {
  if ((&DAT_000017a8)[(uint)DAT_00011c46 * 0x18] == '\x01') {
   puVar2 = &DAT_0000b219;
   puVar6 = &DAT_000017a9 + (uint)DAT_00011c46 * 0x18;
   for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar6;
    puVar2 = puVar2 + 1;
    puVar6 = puVar6 + 1;
   }
  }
 }
 else {
  cVar5 = sub_FFF2BE7B();
  if (cVar5 == '\x01') {
   puVar2 = &DAT_0000b219;
   puVar6 = &DAT_fff9ebb7;
   for (iVar8 = 0x13; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar6;
    puVar2 = puVar2 + 1;
    puVar6 = puVar6 + 1;
   }
  }
  else {
   pcVar3 = &DAT_0000b219;
   pcVar7 = "DV Auto Reply Voice";
   for (iVar8 = 0x13; iVar8 != 0; iVar8 = iVar8 + -1) {
    *pcVar3 = *pcVar7;
    pcVar3 = pcVar3 + 1;
    pcVar7 = pcVar7 + 1;
   }
  }
 }
 iVar8 = sub_FFF6BE93();
 bVar1 = iVar8 == 1;
 cVar5 = '\0';
 if (DAT_0000c0d9 == 0x3c) {
  puVar10 = &DAT_00002710;
 }
 else {
  puVar10 = &DAT_00015f90;
 }
 sub_FFF6BF11((int *)&local_24,&local_28,(uint)puVar10);
 iVar4 = sub_FFF65FC9();
 if (iVar4 == 1) {
  uVar12 = 0xfff33d9b;
  sub_FFF65FE5((int *)&local_24,(int *)&local_28,(int)puVar10);
  cVar5 = '\x03';
  bVar1 = true;
 }
 else {
  uVar12 = 0xfff33da5;
  iVar4 = sub_FFF6BEAA();
  if ((iVar4 == 1) && ((DAT_00011ad8 & 0x80) != 0)) {
   uVar12 = 0xfff33dbc;
   sub_FFF67817(&local_24,(int *)&local_28);
   cVar5 = '\x01';
  }
 }
 DAT_0000b22c = cVar5;
 if ((iVar8 != 0) && (bVar1)) {
  sub_FFF6BF31(&local_24,&local_28);
  uVar9 = local_24 / 100;
  uVar11 = (uVar9 >> 1) + local_28;
  if (uVar9 != 0) {
   uVar11 = uVar11 / uVar9;
  }
  DAT_0000b22d = (undefined1)uVar11;
  sub_FFF6BF31(&local_24,&local_28);
  local_24 = local_24 / 8000 >> 1;
  local_28 = local_28 / 8000 >> 1;
  if (local_24 == 0) {
   local_24 = 1;
  }
  uVar12 = 0xfff33e13;
  sub_FFF32E6D(&DAT_0000b234,local_24,5);
  if ((cVar5 == '\x01') || (cVar5 == '\x03')) {
   uVar12 = 0xfff33e23;
   sub_FFF32E6D(&DAT_0000b22f,local_28,5);
   DAT_0000b22e = 1;
   goto LAB_fff33e3d;
  }
 }
 else if (iVar8 != 0) {
  pcVar3 = &DAT_0000b234;
  pcVar7 = "-:-- ";
  for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar3 = *pcVar7;
   pcVar3 = pcVar3 + 1;
   pcVar7 = pcVar7 + 1;
  }
 }
 DAT_0000b22e = 0;
LAB_fff33e3d:
 if (cVar5 == '\x01') {
  DAT_0000b239 = 0;
 }
 else {
  DAT_0000b239 = CONCAT11(DAT_0000b190,DAT_0000b191);
 }
 if (DAT_0000af88 == '\0') {
  DAT_0000b23b = 0;
 }
 else {
  DAT_0000b23b = 1;
  sub_FFF26BB9(&DAT_0000b23c,0x40,(uint)DAT_0000c111,0,CONCAT13(0xff,(int3)uVar12));
  sub_FFF26BD2(0xb23d,(uint)DAT_0000c111);
 }
 sub_FFF2501F(0,(undefined1 *)&DAT_0000b241);
 return;
}

/* @@ 0xFFF33E95 sub_FFF33E95 | 84B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF33E95(void)
{
 bool bVar1;
 undefined4 uVar2;
 char *pcVar3;
 char *pcVar4;
 uint uVar5;
 char local_14;
 bVar1 = false;
 uVar5 = 0;
 pcVar4 = &DAT_00002280;
 pcVar3 = &DAT_00002260;
 do {
  if (((*pcVar3 == -1) && (uVar2 = sub_FFF4F987(uVar5), *pcVar4 != '\0')) &&
   (local_14 = (char)((uint)uVar2 >> 0x18), local_14 != '\0')) {
   *pcVar4 = '\0';
   sub_FFF4FAB6(pcVar3);
   bVar1 = true;
  }
  uVar5 = uVar5 + 1;
  pcVar3 = pcVar3 + 0x10;
  pcVar4 = pcVar4 + 1;
 } while ((int)uVar5 < 2);
 if (bVar1) {
  sub_FFF4DE08();
  return;
 }
 return;
}

/* @@ 0xFFF33EE9 sub_FFF33EE9 | 122B | ghidra | callers(1): sub_FFF34034 */
void sub_FFF33EE9(char *param_1,uint param_2)
{
 bool bVar1;
 int iVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 byte abStack_18 [4];
 char local_14 [8];
 sub_FFF1AA0A((int)abStack_18,param_2,3);
 uVar5 = 0;
 sub_FFF1ACD2(local_14,abStack_18,3);
 iVar4 = 0;
 iVar2 = 6;
 pcVar3 = local_14;
 bVar1 = false;
 do {
  uVar5 = uVar5 & 0xff;
  if (((*pcVar3 != '0') || (3 < iVar4)) || (bVar1)) {
   param_1[uVar5] = *pcVar3;
   uVar5 = uVar5 + 1 & 0xff;
   if (iVar4 == 1) {
    param_1[uVar5] = ',';
LAB_fff33f39:
    uVar5 = uVar5 + 1;
   }
   else if (iVar4 == 4) {
    param_1[uVar5] = '.';
    goto LAB_fff33f39;
   }
   bVar1 = true;
  }
  iVar4 = iVar4 + 1;
  pcVar3 = pcVar3 + 1;
  iVar2 = iVar2 + -1;
  if (iVar2 == 0) {
   sub_FFF1AB07(param_1 + (uVar5 & 0xff),"MB");
   sub_FFF28053(param_1,'\n','0','\x0f');
   return;
  }
 } while( true );
}

/* @@ 0xFFF33F63 sub_FFF33F63 | 209B | ghidra | callers(1): sub_FFF34034 */
uint sub_FFF33F63(char *param_1,uint param_2)
{
 bool bVar1;
 char cVar2;
 int iVar3;
 int iVar4;
 char *pcVar5;
 uint uVar6;
 char *pcVar7;
 byte abStack_1c [4];
 char local_18 [4];
 byte local_14 [4];
 local_14[0] = (byte)((param_2 % 0xe10) / 0x3c);
 sub_FFF1A9E2(abStack_1c,param_2 / 0xe10 & 0xffff);
 sub_FFF1ACD2(local_18,abStack_1c,2);
 uVar6 = 0;
 pcVar5 = local_18;
 iVar4 = 0;
 iVar3 = 4;
 bVar1 = false;
 pcVar7 = param_1;
 do {
  if (((*pcVar5 != '0') || (2 < iVar4)) || (bVar1)) {
   uVar6 = uVar6 + 1 & 0xff;
   *pcVar7 = *pcVar5;
   pcVar7 = param_1 + uVar6;
   bVar1 = true;
  }
  iVar4 = iVar4 + 1;
  pcVar5 = pcVar5 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 cVar2 = sub_FFF2BE7B();
 if (cVar2 == '\0') {
  sub_FFF1AB07(pcVar7,"h");
  uVar6 = uVar6 + 1;
 }
 else {
  sub_FFF1AB07(pcVar7,&DAT_fff9ebe1);
  uVar6 = uVar6 + 4;
 }
 sub_FFF1AD00(param_1 + (uVar6 & 0xff),local_14,1);
 cVar2 = sub_FFF2BE7B();
 uVar6 = (uVar6 & 0xff) + 2 & 0xff;
 if (cVar2 == '\0') {
  sub_FFF1AB07(param_1 + uVar6,"m");
  uVar6 = uVar6 + 1;
 }
 else {
  sub_FFF1AB07(param_1 + uVar6,&DAT_fff9ebe6);
  uVar6 = uVar6 + 2;
 }
 sub_FFF28053(param_1,'\v','0','\x0f');
 return uVar6 & 0xff;
}

/* @@ 0xFFF34034 sub_FFF34034 | 229B | ghidra | callers(0):  */
void sub_FFF34034(void)
{
 undefined1 *puVar1;
 int iVar2;
 uint uVar3;
 uint local_14;
 uint local_10;
 local_10 = 0;
 local_14 = 0;
 DAT_0000b1fa = 0x18;
 DAT_0000b21b = 0;
 DAT_0000b23b = 0;
 puVar1 = &DAT_0000b21c;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b226;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b230;
 for (iVar2 = 0xb; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 DAT_0000b219 = 1;
 DAT_0000b21a = 1;
 sub_FFF6BB4A(&local_10,&local_14);
 if ((local_10 != 0) || (local_14 != 0)) {
  if (local_14 < 0x28f5c29) {
   uVar3 = local_10 * 100;
   if (local_14 != 0) {
    uVar3 = uVar3 / local_14;
   }
  }
  else {
   uVar3 = (local_10 / 100) * 100;
   if (local_14 / 100 != 0) {
    uVar3 = uVar3 / (local_14 / 100);
   }
  }
  DAT_0000b21b = (undefined1)uVar3;
  sub_FFF33EE9(&DAT_0000b21c,local_10 * 10 + 0x400 >> 0xb);
  sub_FFF33EE9(&DAT_0000b226,local_14 * 10 + 0x400 >> 0xb);
  sub_FFF33F63(&DAT_0000b230,(local_10 * 0x20 + 500) / 1000);
  DAT_0000b23b = 1;
 }
 sub_FFF2501F(0,&DAT_0000b23c);
 return;
}

/* @@ 0xFFF34119 sub_FFF34119 | 14B | ghidra | callers(0):  */
void sub_FFF34119(void)
{
 sub_FFF2E6C3();
 DAT_0000b284 = 0;
 return;
}

/* @@ 0xFFF34127 sub_FFF34127 | 20B | ghidra | callers(0):  */
void sub_FFF34127(void)
{
 sub_FFF2ACDD((char)DAT_00003420 + 1);
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF3413B sub_FFF3413B | 70B | ghidra | callers(0):  */
undefined4 sub_FFF3413B(undefined1 *param_1)
{
 byte bVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar2 = 1;
 if (((((DAT_0000d408 & 0x40) == 0) || ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0)
   ) && (bVar1 = sub_FFF36DC8(), bVar1 == 0)) {
  uVar2 = 0;
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF34181 sub_FFF34181 | 24B | ghidra | callers(0):  */
void sub_FFF34181(undefined1 *param_1)
{
 *param_1 = 1;
 sub_FFF2C498((uint)(byte)((char)DAT_00003422 + DAT_0000aafb));
 return;
}

/* @@ 0xFFF34199 sub_FFF34199 | 7B | ghidra | callers(0):  */
void sub_FFF34199(void)
{
 sub_FFF3C0ED(199);
 return;
}

/* @@ 0xFFF341A0 sub_FFF341A0 | 28B | ghidra | callers(0):  */
void sub_FFF341A0(void)
{
 DAT_0000c3aa = (undefined1)DAT_00003420;
 sub_FFF2BE08(0xa7);
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF341BC sub_FFF341BC | 44B | ghidra | callers(0):  */
void sub_FFF341BC(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 auStack_8 [8];
 puVar1 = auStack_8;
 puVar2 = &DAT_fff9ed2b;
 for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 sub_FFF3E934();
 sub_FFF3EA12();
 puVar1 = auStack_8;
 puVar2 = &DAT_0000d5d0;
 for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *puVar1;
  puVar2 = puVar2 + 1;
  puVar1 = puVar1 + 1;
 }
 sub_FFF3EEFF();
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF341E8 sub_FFF341E8 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF341E8(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF341EE sub_FFF341EE | 8B | ghidra | callers(0):  */
void sub_FFF341EE(void)
{
 sub_FFF4CC77();
 sub_FFF3C2D6();
 return;
}

/* @@ 0xFFF341F6 sub_FFF341F6 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF341F6(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF341FC sub_FFF341FC | 177B | ghidra | callers(0):  */
void sub_FFF341FC(void)
{
 uint uVar1;
 char cVar3;
 undefined1 uVar4;
 undefined1 *puVar2;
 undefined1 *puVar5;
 int iVar6;
 undefined1 auStack_18 [7];
 undefined1 local_11;
 char local_10;
 undefined1 auStack_f [6];
 undefined1 local_9;
 sub_FFF51487((uint)DAT_0000aafb);
 cVar3 = sub_FFF51462();
 if (cVar3 == '\0') {
  sub_FFF3C0ED(0x95);
  return;
 }
 uVar1 = (uint)DAT_0000aafb;
 uVar4 = sub_FFF5146C();
 cVar3 = sub_FFF51462();
 if (cVar3 == '\x02') {
  sub_FFF4CC86(uVar4,*(undefined2 *)(uVar1 * 2 + 0x8fc));
 }
 else {
  if (cVar3 != '\x01') {
   if (cVar3 == '\x03') {
    sub_FFF3E934();
    sub_FFF3EA12();
    sub_FFF514A8(auStack_18,(uint)*(ushort *)(uVar1 * 2 + 0x8fc));
    puVar5 = auStack_18;
    local_10 = '/';
    puVar2 = auStack_f;
    for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar2 = *puVar5;
     puVar2 = puVar2 + 1;
     puVar5 = puVar5 + 1;
    }
    local_9 = local_11;
    sub_FFF57B0A(&DAT_0000d5d0,&local_10);
    sub_FFF3EEFF();
    sub_FFF3BF6F();
    sub_FFF3BF6F();
    sub_FFF3BF6F();
   }
   return;
  }
  sub_FFF4D040(uVar4,*(undefined2 *)(uVar1 * 2 + 0x8fc));
 }
 sub_FFF3C2D6();
 return;
}

/* @@ 0xFFF342AD sub_FFF342AD | 6B | ghidra | callers(0):  */
undefined4 sub_FFF342AD(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF342B3 sub_FFF342B3 | 125B | ghidra | callers(0):  */
void sub_FFF342B3(void)
{
 char cVar1;
 char acStack_c [8];
 sub_FFF53EAF((uint)DAT_0000aafb);
 cVar1 = sub_FFF53E99();
 if (cVar1 == '\0') {
  sub_FFF3C0ED(0x96);
  return;
 }
 cVar1 = sub_FFF53E99();
 if (cVar1 == '\x01') {
  sub_FFF4CCA9(*(ushort *)((uint)DAT_0000aafb * 2 + 0x8fc) & 0xff);
  sub_FFF3C2D6();
  return;
 }
 if (cVar1 == '\x02') {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF5AE35(acStack_c,(uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc));
  sub_FFF57B0A(&DAT_0000d5d0,acStack_c);
  sub_FFF3EEFF();
  sub_FFF3BF6F();
  sub_FFF3BF6F();
 }
 return;
}

/* @@ 0xFFF34330 sub_FFF34330 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34330(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF34336 sub_FFF34336 | 122B | ghidra | callers(0):  */
void sub_FFF34336(void)
{
 char cVar2;
 undefined4 uVar1;
 char local_c;
 char acStack_8 [8];
 cVar2 = sub_FFF566E4();
 if (cVar2 == '\x01') {
  uVar1 = sub_FFF56E91((uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc));
  local_c = (char)((uint)uVar1 >> 0x18);
  sub_FFF4CFF7((undefined1 *)((uint)DAT_0000aafb * 8 + 0x944),local_c);
  sub_FFF3C2D6();
  return;
 }
 if (cVar2 == '\x02') {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF56713(acStack_8,(uint)DAT_0000aafb);
  sub_FFF57B0A(&DAT_0000d5d0,acStack_8);
  sub_FFF3EEFF();
  sub_FFF3BF6F();
  sub_FFF3BF6F();
 }
 return;
}

/* @@ 0xFFF343B0 sub_FFF343B0 | 117B | ghidra | callers(0):  */
int sub_FFF343B0(undefined1 *param_1)
{
 char cVar2;
 undefined4 uVar1;
 int iVar3;
 char local_c;
 cVar2 = sub_FFF566E4();
 iVar3 = 1;
 if (cVar2 == '\x01') {
  uVar1 = sub_FFF56E91((uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc));
  local_c = (char)((uint)uVar1 >> 0x18);
  if (local_c == '\x01') {
   iVar3 = sub_FFF4D14F();
   if ((iVar3 == 0) && (*(char *)((uint)DAT_0000aafb * 8 + 0x944) == '/')) goto LAB_fff34408;
  }
  else {
   if (local_c == '\x02') {
LAB_fff34408:
    iVar3 = 1;
    goto LAB_fff34413;
   }
   if (local_c != '\x03') {
    iVar3 = 2;
    goto LAB_fff34413;
   }
  }
 }
 else if (cVar2 != '\x02') goto LAB_fff34413;
 iVar3 = 0;
LAB_fff34413:
 if ((iVar3 == 1) || (iVar3 != 2)) {
  *param_1 = 1;
 }
 else {
  *param_1 = 0;
 }
 return iVar3;
}

/* @@ 0xFFF34425 sub_FFF34425 | 135B | ghidra | callers(0):  */
void sub_FFF34425(void)
{
 char cVar1;
 char acStack_8 [8];
 cVar1 = sub_FFF53198();
 if (cVar1 == '\x01') {
  sub_FFF4CF29((uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc),'\0');
 }
 else {
  if (cVar1 != '\0') {
   if (cVar1 == '\x02') {
    sub_FFF3E934();
    sub_FFF3EA12();
    sub_FFF4D508(acStack_8,(uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc));
    sub_FFF57B0A(&DAT_0000d5d0,acStack_8);
    sub_FFF3EEFF();
    sub_FFF3BF6F();
    sub_FFF3BF6F();
   }
   return;
  }
  sub_FFF4D069((uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc));
 }
 sub_FFF3C2D6();
 return;
}

/* @@ 0xFFF344AC sub_FFF344AC | 146B | ghidra | callers(0):  */
int sub_FFF344AC(undefined1 *param_1)
{
 bool bVar1;
 char cVar2;
 int iVar3;
 char local_10 [8];
 bVar1 = sub_FFF5322B();
 iVar3 = 1;
 if (bVar1) {
  iVar3 = 2;
  goto LAB_fff34532;
 }
 cVar2 = sub_FFF53198();
 if (cVar2 == '\x01') {
  iVar3 = sub_FFF4CF29((uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc),'\x01');
 }
 else if (cVar2 == '\0') {
LAB_fff3452a:
  iVar3 = 0;
 }
 else if (cVar2 == '\x02') {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF4D508(local_10,(uint)(byte)*(undefined2 *)((uint)DAT_0000aafb * 2 + 0x8fc));
  if ((((DAT_0000d3be & 0x40) == 0) && ((DAT_0000d5c6 & 6) != 0)) || (local_10[0] != '/'))
  goto LAB_fff3452a;
 }
 if ((iVar3 == 1) || (iVar3 != 2)) {
  *param_1 = 1;
  return iVar3;
 }
LAB_fff34532:
 *param_1 = 0;
 return iVar3;
}

/* @@ 0xFFF3453E sub_FFF3453E | 40B | ghidra | callers(1): sub_FFF38917 */
void sub_FFF3453E(void)
{
 if (DAT_00008d61 == 0) {
  DAT_00008d61 = 0x5e;
  return;
 }
 if (DAT_00008d61 == 9) {
  sub_FFF10F6D(9,sub_FFF5363A,0,0);
  return;
 }
 sub_FFF10FAE(DAT_00008d61,'\x01',0);
 return;
}

/* @@ 0xFFF34566 sub_FFF34566 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF34566(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF53762();
 if (iVar1 == 0) {
  *param_1 = 0;
 }
 else {
  *param_1 = 2;
 }
 return 0;
}

/* @@ 0xFFF3457D sub_FFF3457D | 40B | ghidra | callers(1): sub_FFF3893B */
void sub_FFF3457D(void)
{
 if (DAT_00008d61 == 0) {
  DAT_00008d61 = 0x5e;
  return;
 }
 if (DAT_00008d61 == 10) {
  sub_FFF10F6D(10,sub_FFF53658,0,0);
  return;
 }
 sub_FFF10FAE(DAT_00008d61,'\x01',0);
 return;
}

/* @@ 0xFFF345A5 sub_FFF345A5 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF345A5(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF53676();
 if (bVar1) {
  *param_1 = 2;
 }
 else {
  *param_1 = 0;
 }
 return 0;
}

/* @@ 0xFFF345BC sub_FFF345BC | 40B | ghidra | callers(1): sub_FFF38AC8 */
void sub_FFF345BC(void)
{
 if (DAT_00008d61 == 0) {
  DAT_00008d61 = 0x5e;
  return;
 }
 if (DAT_00008d61 == 9) {
  sub_FFF10F6D(9,sub_FFF50A7E,0,0);
  return;
 }
 sub_FFF10FAE(DAT_00008d61,'\x01',0);
 return;
}

/* @@ 0xFFF345E4 sub_FFF345E4 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF345E4(undefined1 *param_1)
{
 sub_FFF50BFB(param_1);
 return 0;
}

/* @@ 0xFFF345EB sub_FFF345EB | 40B | ghidra | callers(1): sub_FFF38ADC */
void sub_FFF345EB(void)
{
 if (DAT_00008d61 == 0) {
  DAT_00008d61 = 0x5e;
  return;
 }
 if (DAT_00008d61 == 10) {
  sub_FFF10F6D(10,sub_FFF50AA5,0,0);
  return;
 }
 sub_FFF10FAE(DAT_00008d61,'\x01',0);
 return;
}

/* @@ 0xFFF34613 sub_FFF34613 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF34613(undefined1 *param_1)
{
 sub_FFF50ACC(param_1);
 return 0;
}

/* @@ 0xFFF3461A sub_FFF3461A | 16B | ghidra | callers(0):  */
undefined4 sub_FFF3461A(undefined1 *param_1)
{
 sub_FFF55246();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF3462A sub_FFF3462A | 16B | ghidra | callers(0):  */
void sub_FFF3462A(void)
{
 sub_FFF10F6D(9,sub_FFF3461A,0,0);
 return;
}

/* @@ 0xFFF3463A sub_FFF3463A | 6B | ghidra | callers(0):  */
undefined4 sub_FFF3463A(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF34640 sub_FFF34640 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF34640(undefined1 *param_1)
{
 sub_FFF552C0();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF34650 sub_FFF34650 | 16B | ghidra | callers(0):  */
void sub_FFF34650(void)
{
 sub_FFF10F6D(10,sub_FFF34640,0,0);
 return;
}

/* @@ 0xFFF34660 sub_FFF34660 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34660(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF34666 sub_FFF34666 | 16B | ghidra | callers(0):  */
void sub_FFF34666(void)
{
 sub_FFF10F6D(0xc,sub_FFF3467C,0,0);
 return;
}

/* @@ 0xFFF34676 sub_FFF34676 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34676(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF3467C sub_FFF3467C | 27B | ghidra | callers(0):  */
undefined4 sub_FFF3467C(undefined1 *param_1)
{
 bool bVar1;
 sub_FFF2C73D();
 bVar1 = sub_FFF54E36();
 if (bVar1) {
  sub_FFF4A2BD();
 }
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF34697 sub_FFF34697 | 1B | ghidra | callers(0):  */
void sub_FFF34697(void)
{
 return;
}

/* @@ 0xFFF34698 sub_FFF34698 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34698(undefined1 *param_1)
{
 *param_1 = 2;
 return 1;
}

/* @@ 0xFFF3469E sub_FFF3469E | 62B | ghidra | callers(0):  */
void sub_FFF3469E(void)
{
 char acStack_8 [8];
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF4C5E1(acStack_8,(uint)DAT_0000aafb);
 sub_FFF57B0A(&DAT_0000d5de,acStack_8);
 sub_FFF4C334(0xd5d7,&DAT_0000d5de);
 sub_FFF3EEFF();
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF346DC sub_FFF346DC | 6B | ghidra | callers(0):  */
undefined4 sub_FFF346DC(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF346E2 sub_FFF346E2 | 36B | ghidra | callers(0):  */
void sub_FFF346E2(void)
{
 sub_FFF4E555((byte)DAT_00003420,(undefined1 *)((uint)DAT_0000aafb * 0xc + 0x904));
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF34706 sub_FFF34706 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34706(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF3470C sub_FFF3470C | 78B | ghidra | callers(0):  */
void sub_FFF3470C(void)
{
 uint uVar1;
 bool bVar2;
 if (DAT_0000bf33 == '\0') {
  uVar1 = sub_FFF56BE5((uint)DAT_0000aafb);
 }
 else {
  bVar2 = sub_FFF56BF2((uint)DAT_0000aafb);
  uVar1 = (uint)bVar2;
 }
 if (uVar1 == 0) {
  if ((DAT_0000d5a8 & 0x40) == 0) {
   sub_FFF4CB2B('\x01');
  }
  sub_FFF4D82A();
 }
 sub_FFF3BF6F();
 DAT_0000d7c5 = DAT_0000d7c5 & 0x3f;
 return;
}

/* @@ 0xFFF3475A sub_FFF3475A | 49B | ghidra | callers(0):  | strings:          */
undefined4 sub_FFF3475A(undefined1 *param_1)
{
 int iVar1;
 char acStack_c [8];
 sub_FFF56705(acStack_c,(uint)DAT_0000aafb);
 iVar1 = sub_FFF7B5FB(acStack_c,"        ",8);
 if (iVar1 == 0) {
  *param_1 = 2;
 }
 else {
  *param_1 = 3;
 }
 return 0;
}

/* @@ 0xFFF3478B sub_FFF3478B | 1B | ghidra | callers(0):  */
void sub_FFF3478B(void)
{
 return;
}

/* @@ 0xFFF3478C sub_FFF3478C | 6B | ghidra | callers(0):  */
undefined4 sub_FFF3478C(undefined1 *param_1)
{
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF34792 sub_FFF34792 | 1B | ghidra | callers(0):  */
void sub_FFF34792(void)
{
 return;
}

/* @@ 0xFFF34793 sub_FFF34793 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34793(undefined1 *param_1)
{
 *param_1 = 2;
 return 1;
}

/* @@ 0xFFF34799 sub_FFF34799 | 26B | ghidra | callers(0):  */
void sub_FFF34799(void)
{
 sub_FFF4D0A0((uint)(byte)((char)DAT_00003422 + DAT_0000aafb));
 sub_FFF3C2D6();
 return;
}

/* @@ 0xFFF347B3 sub_FFF347B3 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF347B3(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF347B9 sub_FFF347B9 | 20B | ghidra | callers(0):  */
void sub_FFF347B9(void)
{
 sub_FFF4DFD2((byte)DAT_00003420,(undefined1 *)0x0);
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF347CD sub_FFF347CD | 6B | ghidra | callers(0):  */
undefined4 sub_FFF347CD(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF347D3 sub_FFF347D3 | 37B | ghidra | callers(0):  */
void sub_FFF347D3(void)
{
 sub_FFF4DFD2((byte)DAT_00003420,(undefined1 *)((uint)DAT_0000aafb * 0x14 + 0x904));
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF347F8 sub_FFF347F8 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF347F8(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF347FE sub_FFF347FE | 20B | ghidra | callers(0):  */
void sub_FFF347FE(void)
{
 sub_FFF53EAF((uint)DAT_0000aafb);
 sub_FFF53AA8();
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF34812 sub_FFF34812 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34812(undefined1 *param_1)
{
 *param_1 = 3;
 return 0;
}

/* @@ 0xFFF34818 sub_FFF34818 | 20B | ghidra | callers(0):  */
void sub_FFF34818(void)
{
 sub_FFF53EAF((uint)DAT_0000aafb);
 sub_FFF53AA8();
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF3482C sub_FFF3482C | 6B | ghidra | callers(0):  */
undefined4 sub_FFF3482C(undefined1 *param_1)
{
 *param_1 = 3;
 return 0;
}

/* @@ 0xFFF34832 sub_FFF34832 | 20B | ghidra | callers(0):  */
void sub_FFF34832(void)
{
 sub_FFF51487((uint)DAT_0000aafb);
 sub_FFF50ED5();
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF34846 sub_FFF34846 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34846(undefined1 *param_1)
{
 *param_1 = 3;
 return 0;
}

/* @@ 0xFFF3484C sub_FFF3484C | 20B | ghidra | callers(0):  */
void sub_FFF3484C(void)
{
 sub_FFF51487((uint)DAT_0000aafb);
 sub_FFF50ED5();
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF34860 sub_FFF34860 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34860(undefined1 *param_1)
{
 *param_1 = 3;
 return 0;
}

/* @@ 0xFFF34866 sub_FFF34866 | 98B | ghidra | callers(5): sub_FFF348C8, sub_FFF348E3, sub_FFF34916, sub_FFF34987, sub_FFF3498C */
void sub_FFF34866(char param_1)
{
 byte bVar1;
 byte bVar2;
 byte local_18 [4];
 byte local_14 [4];
 char local_10 [4];
 bVar1 = 0;
 bVar2 = 0;
 if (param_1 == '\x02') {
  bVar1 = sub_FFF5595C();
 }
 else if (param_1 == '\x03') {
  bVar1 = sub_FFF5595C();
  bVar2 = sub_FFF559A9();
 }
 sub_FFF56523(local_10,local_14,local_18);
 if (((param_1 != local_10[0]) || (bVar1 != local_14[0])) || (bVar2 != local_18[0])) {
  sub_FFF54D93();
  sub_FFF54D69();
 }
 sub_FFF5BFA4(param_1,bVar1,bVar2);
 sub_FFF54D1B();
 sub_FFF3C300(0x5b);
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF348C8 sub_FFF348C8 | 21B | ghidra | callers(0):  */
void sub_FFF348C8(void)
{
 char cVar1;
 cVar1 = sub_FFF55953();
 if (cVar1 == '\x01') {
  sub_FFF55979('\x01',0);
  sub_FFF34866('\x02');
  return;
 }
 return;
}

/* @@ 0xFFF348DD sub_FFF348DD | 6B | ghidra | callers(0):  */
undefined4 sub_FFF348DD(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF348E3 sub_FFF348E3 | 45B | ghidra | callers(0):  */
void sub_FFF348E3(void)
{
 char cVar1;
 sub_FFF55965((uint)DAT_0000aafb);
 cVar1 = sub_FFF55953();
 if (cVar1 == '\x01') {
  sub_FFF55979('\0',(uint)DAT_0000aafb);
  sub_FFF34866('\x02');
  return;
 }
 sub_FFF3C0ED(0x7b);
 return;
}

/* @@ 0xFFF34910 sub_FFF34910 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34910(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF34916 sub_FFF34916 | 90B | ghidra | callers(0):  */
void sub_FFF34916(void)
{
 int iVar1;
 char cVar2;
 undefined1 uVar3;
 undefined1 uVar4;
 sub_FFF559B2((uint)DAT_0000aafb);
 iVar1 = sub_FFF5589B();
 if (iVar1 == 3) {
  sub_FFF55E6A();
  sub_FFF3BF6F();
  return;
 }
 cVar2 = sub_FFF55953();
 if (cVar2 == '\x02') {
  sub_FFF34866('\x03');
  return;
 }
 if (cVar2 == '\x04') {
  uVar3 = sub_FFF5595C();
  uVar4 = sub_FFF559A9();
  sub_FFF56582(uVar3,uVar4);
  sub_FFF3C300(0x77);
  return;
 }
 sub_FFF3C0ED(0x7c);
 return;
}

/* @@ 0xFFF34970 sub_FFF34970 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF34970(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF5589B();
 if (iVar1 == 3) {
  *param_1 = 3;
 }
 else {
  *param_1 = 1;
 }
 return 0;
}

/* @@ 0xFFF34987 sub_FFF34987 | 5B | ghidra | callers(0):  */
void sub_FFF34987(void)
{
 sub_FFF34866('\0');
 return;
}

/* @@ 0xFFF3498C sub_FFF3498C | 5B | ghidra | callers(0):  */
void sub_FFF3498C(void)
{
 sub_FFF34866('\x01');
 return;
}

/* @@ 0xFFF34991 sub_FFF34991 | 28B | ghidra | callers(0):  */
undefined4 sub_FFF34991(undefined1 *param_1)
{
 sub_FFF05BD0(1);
 sub_FFF11039();
 sub_FFF1CF2E(8);
 *param_1 = 0;
 return 3;
}

/* @@ 0xFFF349AD sub_FFF349AD | 17B | ghidra | callers(0):  */
void sub_FFF349AD(void)
{
 sub_FFF10F6D(0x50,sub_FFF34991,0,0);
 return;
}

/* @@ 0xFFF349BE sub_FFF349BE | 28B | ghidra | callers(0):  */
undefined4 sub_FFF349BE(undefined1 *param_1)
{
 sub_FFF05BD0(1);
 sub_FFF11039();
 sub_FFF1CF2E(3);
 *param_1 = 0;
 return 3;
}

/* @@ 0xFFF349DA sub_FFF349DA | 25B | ghidra | callers(0):  */
undefined4 sub_FFF349DA(undefined1 *param_1)
{
 sub_FFF11025(0x4f,sub_FFF349BE);
 *param_1 = 1;
 return 4;
}

/* @@ 0xFFF349F3 sub_FFF349F3 | 17B | ghidra | callers(0):  */
void sub_FFF349F3(void)
{
 sub_FFF10F6D(0x4e,0,sub_FFF349DA,1);
 return;
}

/* @@ 0xFFF34A04 sub_FFF34A04 | 20B | ghidra | callers(0):  */
undefined4 sub_FFF34A04(undefined1 *param_1)
{
 sub_FFF11039();
 sub_FFF0C1FC();
 *param_1 = 4;
 return 3;
}

/* @@ 0xFFF34A18 sub_FFF34A18 | 17B | ghidra | callers(0):  */
void sub_FFF34A18(void)
{
 sub_FFF10F6D(0x51,sub_FFF34A04,0,0);
 return;
}

/* @@ 0xFFF34A29 sub_FFF34A29 | 20B | ghidra | callers(0):  */
undefined4 sub_FFF34A29(undefined1 *param_1)
{
 sub_FFF11039();
 sub_FFF0C1E9();
 *param_1 = 4;
 return 3;
}

/* @@ 0xFFF34A3D sub_FFF34A3D | 17B | ghidra | callers(0):  */
void sub_FFF34A3D(void)
{
 sub_FFF10F6D(0x52,sub_FFF34A29,0,0);
 return;
}

/* @@ 0xFFF34A4E sub_FFF34A4E | 27B | ghidra | callers(0):  */
void sub_FFF34A4E(void)
{
 DAT_0000af89 = 0;
 DAT_0000b1f0 = 2;
 DAT_0000b980 = DAT_0000b980 | 0x10;
 return;
}

/* @@ 0xFFF34A69 sub_FFF34A69 | 60B | ghidra | callers(1): sub_FFF28C7C */
undefined4 sub_FFF34A69(void)
{
 undefined4 in_R1;
 undefined4 uVar1;
 if (DAT_0000b1f0 == '\x02') {
  if (DAT_0000af89 == '\0') {
   if (DAT_0000b5a8 == '\x04') {
    DAT_0000af89 = '\x01';
   }
  }
  else if (DAT_0000b5a8 == '\0') {
   sub_FFF34AA5();
   uVar1 = sub_FFF05BD0(3);
   return uVar1;
  }
 }
 return in_R1;
}

/* @@ 0xFFF34AA5 sub_FFF34AA5 | 18B | ghidra | callers(8): sub_FFF1CF2E, sub_FFF21A70, sub_FFF24337, sub_FFF28FBC, sub_FFF34A69 */
void sub_FFF34AA5(void)
{
 DAT_0000b1f0 = 0;
 DAT_0000b980 = DAT_0000b980 | 0x10;
 return;
}

/* @@ 0xFFF34AB7 sub_FFF34AB7 | 1B | ghidra | callers(0):  */
void sub_FFF34AB7(void)
{
 return;
}

/* @@ 0xFFF34AB8 sub_FFF34AB8 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF34AB8(undefined1 *param_1)
{
 *param_1 = 2;
 return 1;
}

/* @@ 0xFFF34ABE sub_FFF34ABE | 14B | ghidra | callers(2): sub_FFF3BC8B, sub_FFF3BCC8 */
undefined1 sub_FFF34ABE(uint param_1)
{
 return (&DAT_fff855f4)[(param_1 & 0xff) * 0xc];
}

/* @@ 0xFFF34ACC sub_FFF34ACC | 117B | ghidra | callers(0):  | strings: .icf */
void sub_FFF34ACC(undefined1 *param_1,undefined1 *param_2)
{
 int iVar1;
 undefined1 *puVar2;
 char *pcVar3;
 iVar1 = sub_FFF6505E(&DAT_00000554);
 pcVar3 = (char *)&DAT_00011c6c;
 if (iVar1 == 0) {
  sub_FFF10FAE(0x26,'\x01',0);
  *param_2 = 2;
 }
 else {
  *param_2 = 1;
  if (DAT_00011c58 == '\0') {
   DAT_00011c58 = '\n';
  }
 }
 puVar2 = &DAT_00011c59;
 for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_00011c59;
 for (iVar1 = 0xf; iVar1 != 0; iVar1 = iVar1 + -1) {
  *puVar2 = *param_1;
  puVar2 = puVar2 + 1;
  param_1 = param_1 + 1;
 }
 for (; *pcVar3 == ' '; pcVar3 = pcVar3 + -1) {
 }
 builtin_strncpy(pcVar3 + 1,".icf",5);
 DAT_00002c30 = 0;
 return;
}

/* @@ 0xFFF34B41 sub_FFF34B41 | 10B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF34B41(void)
{
 DAT_0000343c = 0;
 return;
}

/* @@ 0xFFF34B4B sub_FFF34B4B | 34B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF34B4B(void)
{
 DAT_0000344c = 0x7fff;
 DAT_00003448 = 0x7fff;
 DAT_0000344e = 0;
 DAT_0000343c = 1;
 return;
}

/* @@ 0xFFF34B6D sub_FFF34B6D | 33B | ghidra | callers(1): sub_FFF43730 */
void sub_FFF34B6D(void)
{
 DAT_0000344c = DAT_00003448._2_2_;
 DAT_0000344e = (ushort)DAT_0000d5b0;
 return;
}

/* @@ 0xFFF34B8E sub_FFF34B8E | 17B | ghidra | callers(1): sub_FFF34BE3 */
void sub_FFF34B8E(void)
{
 DAT_00003448._2_2_ = DAT_0000344c;
 return;
}

/* @@ 0xFFF34B9F sub_FFF34B9F | 37B | ghidra | callers(1): sub_FFF1366C */
void sub_FFF34B9F(undefined1 param_1)
{
 if (DAT_0000343c != '\0') {
  (&DAT_0000343e)[DAT_00003448._0_1_] = param_1;
  DAT_00003448._0_1_ = DAT_00003448._0_1_ + 1;
  if (9 < DAT_00003448._0_1_) {
   DAT_00003448._0_1_ = 0;
  }
 }
 return;
}

/* @@ 0xFFF34BC4 sub_FFF34BC4 | 31B | ghidra | callers(1): sub_FFF34BE3 */
uint sub_FFF34BC4(uint param_1,byte param_2)
{
 return (uint)(byte)((0x40 < param_2) * '@' + (0x40 >= param_2) * param_2) * 0xa7feb +
    (param_1 & 0xffff) * 0xfac0 >> 0x10;
}

/* @@ 0xFFF34BE3 sub_FFF34BE3 | 150B | ghidra | callers(1): sub_FFF34DB4 */
void sub_FFF34BE3(void)
{
 uint uVar1;
 byte bVar2;
 char cVar5;
 int iVar3;
 uint uVar4;
 byte bVar6;
 uint uVar7;
 cVar5 = sub_FFF43846();
 if (cVar5 != '\0') {
  DAT_00003448._1_1_ = DAT_00003448._0_1_;
  sub_FFF34B8E();
  return;
 }
 iVar3 = sub_FFF12643();
 if (iVar3 == 0) {
  DAT_00003448._1_1_ = DAT_00003448._0_1_;
  DAT_00003448._2_2_ = 0x428f;
 }
 else {
  if ((DAT_0000d5b5 & DAT_0000d5b4) != 0) {
   DAT_00003448._1_1_ = DAT_00003448._0_1_;
   return;
  }
  uVar7 = (uint)DAT_00003448._1_1_;
  uVar1 = (uint)DAT_00003448._0_1_;
  if (uVar1 != uVar7) {
   do {
    bVar2 = (&DAT_0000343e)[uVar7];
    bVar6 = (byte)((int)(uint)bVar2 >> 1);
    uVar4 = sub_FFF34BC4((uint)DAT_00003448._2_2_,bVar6);
    DAT_00003448._2_2_ = (ushort)uVar4;
    uVar4 = sub_FFF34BC4(uVar4,bVar2 - bVar6);
    uVar7 = uVar7 + 1 & 0xff;
    DAT_00003448._2_2_ = (ushort)uVar4;
    if (9 < uVar7) {
     uVar7 = 0;
    }
   } while (uVar1 != uVar7);
   DAT_00003448._1_1_ = (char)uVar7;
   return;
  }
 }
 return;
}

/* @@ 0xFFF34C79 sub_FFF34C79 | 42B | ghidra | callers(2): sub_FFF34CA3, sub_FFF34D00 */
undefined * sub_FFF34C79(void)
{
 byte bVar1;
 byte bVar2;
 bool bVar3;
 bVar1 = sub_FFF43A88();
 bVar2 = sub_FFF43A56();
 if (bVar2 == 8) {
  bVar1 = bVar1 + 4;
 }
 else {
  bVar3 = sub_FFF12663();
  if (bVar3) {
   bVar1 = 3;
  }
 }
 return &DAT_fff8cbce + (uint)bVar1 * 10;
}

/* @@ 0xFFF34CA3 sub_FFF34CA3 | 78B | ghidra | callers(3): sub_FFF36C71, sub_FFF3A7FA, sub_FFF43730 */
void sub_FFF34CA3(void)
{
 byte bVar2;
 short *psVar1;
 uint uVar3;
 bVar2 = sub_FFF43A56();
 if ((bVar2 == 7) || (bVar2 == 8)) {
  psVar1 = (short *)sub_FFF34C79();
  bVar2 = (DAT_0000d5be < 0x2a) * '*' + (DAT_0000d5be >= 0x2a) * DAT_0000d5be;
  uVar3 = (uint)(ushort)psVar1[1] + (uint)(ushort)psVar1[4];
  if (bVar2 < 0x55) {
   uVar3 = (uint)(ushort)(*psVar1 + psVar1[3]) -
       (((uint)(ushort)(*psVar1 + psVar1[3]) - (uVar3 & 0xffff)) * (uint)(byte)(bVar2 - 0x2a)
       ) / 0x2b;
  }
  DAT_00003448._2_2_ = (undefined2)(uVar3 << 6);
 }
 return;
}

/* @@ 0xFFF34CF1 sub_FFF34CF1 | 15B | ghidra | callers(2): sub_FFF34D00, sub_FFF34F69 */
undefined4 sub_FFF34CF1(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_1 == '\a') || (param_1 == '\b')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF34D00 sub_FFF34D00 | 76B | ghidra | callers(2): sub_FFF34DB4, sub_FFF34ECA */
undefined4 sub_FFF34D00(byte param_1,char param_2)
{
 byte bVar3;
 int iVar1;
 ushort *puVar2;
 uint uVar4;
 bVar3 = sub_FFF43A56();
 iVar1 = sub_FFF34CF1(bVar3);
 if (iVar1 != 0) {
  puVar2 = (ushort *)sub_FFF34C79();
  uVar4 = (uint)puVar2[1];
  if (param_1 < 0x55) {
   uVar4 = (uint)*puVar2 - ((*puVar2 - uVar4) * (uint)(byte)(param_1 - 0x2a)) / 0x2b;
  }
  if (param_2 != '\0') {
   uVar4 = uVar4 + puVar2[2];
  }
  iVar1 = sub_FFF356CA();
  if ((int)(uVar4 & 0xffff) < iVar1) {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF34D4C sub_FFF34D4C | 39B | ghidra | callers(0):  */
void sub_FFF34D4C(void)
{
 undefined1 uVar2;
 undefined4 uVar1;
 uVar2 = 0;
 if ((DAT_0000d5f2 & 0xf) == 8) {
  uVar1 = sub_FFF34D00(0x2a,DAT_0000d5b3);
  uVar2 = (undefined1)uVar1;
 }
 DAT_0000d5b3 = uVar2;
 return;
}

/* @@ 0xFFF34D73 sub_FFF34D73 | 55B | ghidra | callers(1): sub_FFF34ECA */
void sub_FFF34D73(void)
{
 int iVar1;
 int iVar2;
 undefined1 uVar3;
 uVar3 = 0;
 if ((DAT_0000d5f2 & 0xf) == 8) {
  iVar2 = 0x16;
  if (DAT_0000d5b2 == '\0') {
   iVar2 = 0x2c;
  }
  iVar1 = sub_FFF35534();
  if (iVar2 < iVar1) {
   uVar3 = 1;
  }
 }
 DAT_0000d5b2 = uVar3;
 return;
}

/* @@ 0xFFF34DAA sub_FFF34DAA | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF34DAA(void)
{
 DAT_00003436 = 0;
 return;
}

/* @@ 0xFFF34DB4 sub_FFF34DB4 | 278B | ghidra | callers(1): sub_FFF34ECA */
void sub_FFF34DB4(void)
{
 uint uVar1;
 char cVar2;
 ushort uVar3;
 byte bVar4;
 uint uVar5;
 sub_FFF34BE3();
 if (((DAT_0000da85 & 0x40) == 0) || (DAT_0000b1c9 != '\0')) {
  uVar5 = 0;
  DAT_00003436 = 0;
  goto LAB_fff34eac;
 }
 uVar1 = sub_FFF35534();
 if (0x437 < uVar1) {
  uVar1 = 0x437;
 }
 cVar2 = sub_FFF4382A('\x01');
 if (cVar2 == '\0') {
  DAT_00003436 = (undefined2)uVar1;
 }
 else {
  DAT_00003436 = 0;
 }
 cVar2 = sub_FFF43846();
 bVar4 = DAT_0000d5be;
 uVar5 = 0;
 if (cVar2 != '\0') {
  uVar5 = (uint)DAT_0000344e;
  goto LAB_fff34eac;
 }
 if ((((DAT_0000da92 & 0x80) != 0) || ((DAT_00008912 & 0x80) != 0)) || (DAT_000008f9 != '\0'))
 goto LAB_fff34eac;
 cVar2 = sub_FFF4382A('\0');
 if (cVar2 == '\0') {
  if ((DAT_0000d5f2 & 0xf) == 8) {
   bVar4 = (bVar4 < 0x2a) * '*' + (bVar4 >= 0x2a) * bVar4;
  }
LAB_fff34e65:
  if (bVar4 < 0x2a) {
   uVar5 = 1;
   goto LAB_fff34eac;
  }
  if (0x54 < bVar4) {
   uVar3 = DAT_00003438;
   if (DAT_0000d5b0 == 0) {
    uVar3 = DAT_00003438 + 0x16;
   }
   if ((int)uVar1 <= (int)(uint)uVar3) goto LAB_fff34eac;
  }
 }
 else if (bVar4 < 0x2a) {
  bVar4 = 0x2a;
 }
 else {
  if (bVar4 < 0x56) goto LAB_fff34e65;
  bVar4 = 0x54;
 }
 uVar5 = sub_FFF34D00(bVar4,DAT_0000d5b0);
LAB_fff34eac:
 if ((uVar5 & 0xff) != (uint)DAT_0000d5b0) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  DAT_0000d5b0 = DAT_0000d5b0 == 0;
 }
 return;
}

/* @@ 0xFFF34ECA sub_FFF34ECA | 48B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF34ECA(void)
{
 sub_FFF34DB4();
 sub_FFF34D73();
 sub_FFF34D4C();
 return;
}

/* @@ 0xFFF34ED3 sub_FFF34ED3 | 77B | ghidra | callers(1): sub_FFF43463 */
void sub_FFF34ED3(void)
{
 byte bVar1;
 bVar1 = sub_FFF43A56();
 DAT_0000d5be = 0;
 if (((((DAT_0000c2b9 != '\0') || (bVar1 == 6)) || (bVar1 == 7)) || ((bVar1 == 9 || (bVar1 == 8))))
  && (0x65 < (byte)DAT_0000b1ec)) {
  bVar1 = (byte)DAT_0000b1ec;
  if ((byte)DAT_0000b1ec == 0xff) {
   bVar1 = 0xfe;
  }
  DAT_0000d5be = (undefined1)(((uint)(byte)(bVar1 + 0x9a) * 0xff) / 0x98);
 }
 return;
}

/* @@ 0xFFF34F20 sub_FFF34F20 | 73B | ghidra | callers(3): sub_FFF0845C, sub_FFF43463, sub_FFF4440A */
void sub_FFF34F20(void)
{
 bool bVar1;
 uint uVar2;
 uVar2 = 0;
 if (0x54 < DAT_0000d5be) {
  uVar2 = ((uint)(byte)(DAT_0000d5be + 0xab) * 0x3ff) / 0xaa;
 }
 DAT_00003438 = (undefined2)uVar2;
 uVar2 = sub_FFF1AB9A(uVar2,(ushort *)&LAB_fff8cac4,(ushort *)&LAB_fff8cae4,0x10);
 bVar1 = 0x20 < (uVar2 & 0xff);
 DAT_0000b193 = bVar1 * ' ' + !bVar1 * (char)uVar2;
 return;
}

/* @@ 0xFFF34F69 sub_FFF34F69 | 71B | ghidra | callers(1): sub_FFF68976 */
undefined1 sub_FFF34F69(void)
{
 int iVar1;
 byte bVar2;
 if ((DAT_0000d5f2 & 0xf) == 8) {
  if (DAT_00003fcc != 0) {
   return 1;
  }
 }
 else {
  iVar1 = sub_FFF34CF1(DAT_0000d5f2 & 0xf);
  bVar2 = 0x55;
  if (iVar1 != 0) {
   bVar2 = 0x2a;
  }
  if (bVar2 <= DAT_0000d5be) {
   return DAT_0000d5b0;
  }
 }
 return 0;
}

/* @@ 0xFFF34FB0 sub_FFF34FB0 | 37B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF34FB0(void)
{
 DAT_0000b1c0 = 0;
 DAT_0000b1c1 = 2;
 DAT_0000b1c2 = 0;
 DAT_0000b1c3 = 0;
 return;
}

/* @@ 0xFFF34FD5 sub_FFF34FD5 | 43B | ghidra | callers(1): sub_FFF66CAF */
void sub_FFF34FD5(char param_1)
{
 if (param_1 != '\0') {
  DAT_0000b1c0 = 1;
  DAT_0000b1c1 = 0;
  DAT_0000b1c2 = 0;
  DAT_0000b1c3 = 6;
 }
 return;
}

/* @@ 0xFFF35000 sub_FFF35000 | 129B | ghidra | callers(1): sub_FFF35127 */
void sub_FFF35000(void)
{
 bool bVar1;
 uint uVar2;
 if (DAT_0000b1c0 != '\0') {
  if (DAT_0000b1c3 != '\0') {
   DAT_0000b1c3 = DAT_0000b1c3 + -1;
  }
  if (DAT_0000b1c1 == '\0') {
   if (DAT_0000b1c3 == '\0') {
    DAT_0000b1c2 = 0;
    DAT_0000b1c1 = 1;
    DAT_0000b1c3 = 200;
    return;
   }
  }
  else if (DAT_0000b1c1 == '\x01') {
   uVar2 = sub_FFF1AB9A((uint)DAT_0000b194,(ushort *)&LAB_fff8cae4,(ushort *)&DAT_fff8cb04,0x10);
   bVar1 = (uint)DAT_0000b1c2 < (uVar2 & 0xff);
   DAT_0000b1c2 = bVar1 * (char)uVar2 + !bVar1 * DAT_0000b1c2;
   if (DAT_0000b1c3 == '\0') {
    DAT_0000b1c1 = '\x02';
   }
  }
 }
 return;
}

/* @@ 0xFFF35081 sub_FFF35081 | 9B | ghidra | callers(1): sub_FFF65EFC */
undefined1 sub_FFF35081(void)
{
 return DAT_0000b1c2;
}

/* @@ 0xFFF3508A sub_FFF3508A | 10B | ghidra | callers(1): sub_FFF66CAF */
void sub_FFF3508A(void)
{
 DAT_0000b1c0 = 0;
 return;
}

/* @@ 0xFFF35094 sub_FFF35094 | 11B | ghidra | callers(1): sub_FFF6EC8C */
void sub_FFF35094(void)
{
 DAT_0000b1c4 = 0x200;
 return;
}

/* @@ 0xFFF3509F sub_FFF3509F | 18B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF3509F(void)
{
 if (DAT_0000b1c4._0_1_ == '\0') {
  DAT_0000b1c4 = 0x1000006;
 }
 return;
}

/* @@ 0xFFF350B1 sub_FFF350B1 | 106B | ghidra | callers(0):  */
void sub_FFF350B1(void)
{
 bool bVar1;
 uint uVar2;
 char cVar3;
 if (DAT_0000b1c4._0_1_ != '\0') {
  if ((char)DAT_0000b1c4 == '\0') {
   cVar3 = '\0';
  }
  else {
   cVar3 = (char)DAT_0000b1c4 + -1;
   DAT_0000b1c4._2_2_ = CONCAT11(DAT_0000b1c4._2_1_,cVar3);
  }
  if (DAT_0000b1c4._2_1_ == '\0') {
   if (cVar3 == '\0') {
    DAT_0000b1c4._2_2_ = 0x1c8;
    DAT_0000b1c4._1_1_ = 0;
    return;
   }
  }
  else if (DAT_0000b1c4._2_1_ == '\x01') {
   uVar2 = sub_FFF1AB9A((uint)DAT_0000b194,(ushort *)&LAB_fff8cae4,(ushort *)&DAT_fff8cb04,0x10);
   bVar1 = (uint)DAT_0000b1c4._1_1_ < (uVar2 & 0xff);
   DAT_0000b1c4._1_1_ = bVar1 * (char)uVar2 + !bVar1 * DAT_0000b1c4._1_1_;
   if ((char)DAT_0000b1c4 == '\0') {
    DAT_0000b1c4._2_2_ = 0x200;
   }
  }
 }
 return;
}

/* @@ 0xFFF3511B sub_FFF3511B | 12B | ghidra | callers(1): sub_FFF6F367 */
undefined1 sub_FFF3511B(void)
{
 DAT_0000b1c4._0_1_ = 0;
 return DAT_0000b1c4._1_1_;
}

/* @@ 0xFFF35127 sub_FFF35127 | 131B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF35127(void)
{
 if ((byte)DAT_0000da1c < 5) {
  return;
 }
 DAT_0000da1c._1_1_ = 0;
 sub_FFF351D8();
 sub_FFF35000();
 sub_FFF350B1();
 return;
}

/* @@ 0xFFF35140 sub_FFF35140 | 112B | ghidra | callers(1): sub_FFF351B0 */
void sub_FFF35140(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000b199 = 0;
 DAT_0000b19d = 0;
 DAT_0000b1a1 = 0;
 DAT_0000b1a5 = 0;
 DAT_0000b1a9 = 0;
 DAT_0000b19a = 0;
 DAT_0000b19e = 0;
 DAT_0000b1a2 = 0;
 DAT_0000b1a6 = 0;
 DAT_0000b1aa = 0;
 puVar1 = &DAT_0000b17d;
 for (iVar2 = 0xf; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b1af;
 for (iVar2 = 0xf; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 if ((DAT_0000c2b0 != '\0') && ((DAT_0000da85 & 0x40) == 0)) {
  DAT_0000b196 = 0;
 }
 return;
}

/* @@ 0xFFF351B0 sub_FFF351B0 | 40B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF351B0(void)
{
 sub_FFF35140();
 DAT_0000b1ae = DAT_0000b1ae & 0x7f;
 DAT_0000b1ac = 0;
 DAT_0000b1ad = 0;
 DAT_0000b195 = 0;
 DAT_0000b196 = 0;
 return;
}

