/* @@ 0x08042D42 sub_8042D42 | 556B | ghidra | callers(1): sub_803C1F4 */
void sub_8042D42(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 undefined1 extraout_r0;
 char extraout_r0_00;
 int iVar1;
 undefined4 extraout_r3;
 int iVar2;
 uint uVar3;
 byte *pbVar4;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 uVar3 = local_28 & 0xff;
 iVar2 = uVar3 * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(byte **)(&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(byte **)(&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(byte **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 sub_8040B4C(0x20001f44,5,0x20);
 sub_80404A6(&DAT_20001faf,(undefined1 *)0x0,auStack_30);
 iVar2 = uVar3 * 0x4e;
 sub_802E2C4((uint)DAT_20001faf,(uint)(byte)(&DAT_20001160)[iVar2],(undefined4 *)&DAT_20001f44,
       extraout_r3);
 uVar3 = sub_802FD28(0x20001f44,5);
 sub_802FD88((uint)DAT_20001faf,&DAT_20001f44,uVar3,0,(char *)0x0);
 pbVar4 = &DAT_20001156 + iVar2;
 sub_802FD88(3,pbVar4,10,0,(char *)0x0);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f04 = 3;
 DAT_20001f0d = 0;
 uVar3 = sub_802FD28((int)pbVar4,10);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = pbVar4;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f78 = DAT_20001f78 + extraout_r0_00;
 DAT_20001f04 = DAT_20001faf;
 DAT_20001f0d = 0;
 DAT_20001f7a = extraout_r0;
 uVar3 = sub_802FD28(0x20001f44,5);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = &DAT_20001f44;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08042F78 sub_8042F78 | 430B | ghidra | callers(1): sub_803C1F4 */
void sub_8042F78(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 int iVar4;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar4 = (local_28 & 0xff) * 0x19;
 iVar3 = param_1 + iVar4;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar3 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar3 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar3 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x38;
 DAT_20001f04 = 3;
 DAT_20001f0d = 2;
 uVar2 = sub_802FD28((int)(&DAT_20001077 + iVar4),8);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = &DAT_20001077 + iVar4;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08043126 sub_8043126 | 408B | ghidra | callers(1): sub_803C1F4 */
undefined8 sub_8043126(undefined4 param_1,char *param_2,int param_3,byte *param_4,byte *param_5)
{
 int iVar1;
 uint uVar2;
 int extraout_r3;
 byte *pbVar3;
 iVar1 = param_3 * 0x4e;
 uVar2 = (uint)(byte)(&DAT_20001158)[iVar1];
 if (uVar2 == 0) {
  DAT_20001f78 = *param_2 + '\x02';
  DAT_20001f79 = param_2[1] + '\x01';
  DAT_20001f7a = 0xc;
  DAT_20001f04 = 7;
  DAT_20001f0d = 0;
  DAT_20001f0c = 2;
  DAT_20001f08 = &DAT_20001156 + iVar1;
  sub_803A5D4(&DAT_20001f78,&DAT_20001f04,(&DAT_20001158)[iVar1]);
  if ((&DAT_20001159)[iVar1] != '\0') {
   DAT_20001f78 = *param_2 + '\x05';
   DAT_20001f79 = param_2[1] + '\x10';
   DAT_20001f7a = 0;
   DAT_20001f7b = 0;
   DAT_20001f7c = &DAT_0804c3e4;
   sub_803A74A(&DAT_20001f78,&DAT_20001f7c,0,extraout_r3);
  }
 }
 else {
  DAT_20001f78 = *param_2 + 1;
  DAT_20001f79 = param_2[1] + '\x02';
  if (uVar2 - 1 < 2) {
   sub_803C078(DAT_20001f78,DAT_20001f79,&UNK_0804d2c0 + uVar2 * 8,0);
  }
  DAT_20001f78 = *param_2 + '\x02';
  DAT_20001f79 = param_2[1] + '\t';
  DAT_20001f7a = 0xc;
  DAT_20001f04 = 7;
  DAT_20001f0d = 0;
  DAT_20001f0c = 2;
  DAT_20001f08 = &DAT_20001156 + iVar1;
  sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 }
 DAT_20001f78 = *param_2 + '\x19';
 DAT_20001f79 = param_2[1] + '\x01';
 DAT_20001f7a = 0x3c;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 DAT_20001f0c = 10;
 DAT_20001f08 = &DAT_2000115a + iVar1;
 sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f78 = *param_2 + ']';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x24;
 DAT_20001f04 = 2;
 DAT_20001f0d = 0;
 DAT_20001f0c = 6;
 DAT_20001f08 = (undefined *)(iVar1 + 0x20001164);
 sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f78 = *param_2 + -0x78;
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x19;
 DAT_20001f04 = 2;
 DAT_20001f0d = 0;
 DAT_20001f0c = 5;
 DAT_20001f08 = &DAT_2000116a + iVar1;
 sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f78 = *param_2 + '\x17';
 DAT_20001f79 = param_2[1] + '\x0e';
 DAT_20001f7a = 0x8a;
 sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
 DAT_20001f0d = 0;
 DAT_20001f0c = 0x10;
 DAT_20001f08 = &DAT_2000116f + iVar1;
 pbVar3 = param_5;
 sub_803E4F4(4,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 uVar2 = (uint)*param_5;
 sub_803A65E(&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 return CONCAT44(pbVar3,uVar2);
}

/* @@ 0x080432BE sub_80432BE | 482B | ghidra | callers(1): sub_803C1F4 */
void sub_80432BE(undefined4 param_1,char *param_2,int param_3,int param_4)
{
 char cVar1;
 byte bVar2;
 uint extraout_r0;
 uint uVar3;
 undefined1 *puVar4;
 int iVar5;
 int iVar6;
 uint uVar7;
 uint uVar8;
 byte *pbVar9;
 int iVar10;
 undefined *puVar11;
 int iVar12;
 byte local_30 [8];
 char *local_28;
 iVar6 = param_3 * 0x4e;
 local_28 = param_2;
 if ((&DAT_20001159)[iVar6] != '\0') {
  DAT_20001f78 = *param_2 + '\x02';
  DAT_20001f79 = param_2[1] + '\x03';
  DAT_20001f7a = 0;
  DAT_20001f7b = 0;
  DAT_20001f7c = &DAT_0804c25c;
  sub_803A74A(&DAT_20001f78,&DAT_20001f7c,1,param_4);
 }
 DAT_20001f78 = *local_28 + '\n';
 DAT_20001f79 = local_28[1] + '\x02';
 DAT_20001f7a = 0xc;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 DAT_20001f0c = 3;
 DAT_20001f08 = &DAT_20001156 + iVar6;
 sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 uVar3 = 0;
 local_30[0] = 0;
 local_30[1] = 0;
 iVar5 = 0x46;
 puVar4 = &DAT_2000115a + iVar6;
 do {
  if ((&DAT_2000115a + iVar6)[uVar3] == '*') {
   if ((&DAT_200011a0)[iVar6] == ' ') {
    iVar10 = iVar6 + 0x20001045;
    iVar12 = 3;
    do {
     (&DAT_20001b6c)[uVar3] = *(undefined1 *)(iVar10 + 0x15c);
     (&DAT_20001bb6)[uVar3] = 1;
     uVar3 = uVar3 + 1 & 0xff;
     iVar10 = iVar10 + 1;
     iVar12 = iVar12 + -1;
    } while (iVar12 != 0);
   }
   else {
    iVar10 = 4;
    puVar11 = &DAT_20001044 + iVar6;
    do {
     (&DAT_20001b6c)[uVar3] = puVar11[0x15c];
     (&DAT_20001bb6)[uVar3] = 1;
     uVar3 = uVar3 + 1 & 0xff;
     puVar11 = puVar11 + 1;
     iVar10 = iVar10 + -1;
    } while (iVar10 != 0);
   }
  }
  else {
   (&DAT_20001b6c)[uVar3] = *puVar4;
   (&DAT_20001bb6)[uVar3] = 0;
   uVar3 = uVar3 + 1 & 0xff;
  }
  puVar4 = puVar4 + 1;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 DAT_20001f78 = *local_28 + 0x1e;
 DAT_20001f79 = local_28[1] + 2;
 DAT_20001f7a = 0x84;
 DAT_20001f7b = 0xc;
 DAT_20001f04 = 3;
 DAT_20001f0d = 0;
 pbVar9 = &DAT_20001b6c;
 uVar8 = 0;
 uVar3 = 0x4a;
 iVar6 = 2;
 do {
  sub_802FD88((uint)DAT_20001f04,pbVar9,0x4a,DAT_20001f7a,(char *)local_30);
  bVar2 = local_30[0];
  if ((uVar3 & 0xff) <= (uint)local_30[0]) {
   bVar2 = (byte)uVar3;
  }
  local_30[0] = bVar2;
  uVar7 = 0;
  if (bVar2 != 0) {
   do {
    local_30[1] = pbVar9[uVar7];
    sub_802FD88((uint)DAT_20001f04,local_30 + 1,1,0,(char *)0x0);
    cVar1 = (&DAT_20001bb6)[uVar8 + uVar7];
    if (cVar1 != '\0') {
     sub_802FBE8((uint)DAT_20001f78,(uint)DAT_20001f79,extraout_r0 & 0xff,(uint)DAT_20001f7b,1)
     ;
    }
    sub_8004BA0((uint)DAT_20001f04,local_30 + 1,1,&DAT_20001f78,DAT_20001f79,cVar1 != '\0');
    uVar7 = uVar7 + 1 & 0xff;
   } while (uVar7 < local_30[0]);
  }
  DAT_20001f78 = *local_28 + 0x1e;
  DAT_20001f79 = DAT_20001f7b + 1 + DAT_20001f79;
  uVar7 = (uint)local_30[0];
  pbVar9 = pbVar9 + uVar7;
  uVar8 = uVar8 + uVar7 & 0xff;
  uVar3 = (uVar3 & 0xff) - uVar7;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 return;
}

/* @@ 0x080434A4 sub_80434A4 | 476B | ghidra | callers(1): sub_803C1F4 */
void sub_80434A4(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 undefined1 auStack_30 [4];
 char *local_2c;
 uint local_28;
 local_2c = param_3;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *local_2c + '\x05';
 DAT_20001f79 = local_2c[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 uVar3 = local_28 & 0xff;
 iVar2 = uVar3 * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 iVar2 = uVar3 * 0x4e;
 if ((&DAT_20001156)[iVar2] == '\x01') {
  DAT_20001f04 = 3;
 }
 else if ((&DAT_20001156)[iVar2] == '\x02') {
  DAT_20001f04 = 6;
 }
 else {
  DAT_20001f04 = 7;
 }
 DAT_20001f78 = *local_2c + '\x05';
 DAT_20001f79 = local_2c[1] + '\x0f';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 2;
 uVar3 = sub_802FD28((int)(&DAT_20001157 + iVar2),0x46);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = &DAT_20001157 + iVar2;
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x08043688 sub_8043688 | 132B | ghidra | callers(1): sub_803C1F4 */
void sub_8043688(undefined4 param_1,char *param_2,int param_3,byte *param_4,char *param_5)
{
 uint uVar1;
 sub_803C078(*param_2 + 4,param_2[1] + '\x05',&DAT_0804d758,0);
 DAT_20001f78 = *param_2 + '\x19';
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f7a = 0x84;
 DAT_20001f7b = 0xc;
 uVar1 = sub_802FD28((int)(&DAT_20001077 + param_3 * 0x19),0x14);
 DAT_20001f0c = (undefined1)uVar1;
 DAT_20001f08 = &DAT_20001077 + param_3 * 0x19;
 DAT_20001f0d = 0;
 DAT_20001f04 = 7;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 return;
}

/* @@ 0x08043710 sub_8043710 | 80B | ghidra | callers(1): sub_803C1F4 */
void sub_8043710(undefined4 param_1,char *param_2,int param_3,undefined1 *param_4,
        undefined1 *param_5)
{
 uint uVar1;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0xc;
 uVar1 = sub_802FD28((int)(&DAT_20001077 + param_3 * 0x19),0x14);
 DAT_20001f0c = (undefined1)uVar1;
 DAT_20001f08 = &DAT_20001077 + param_3 * 0x19;
 DAT_20001f0d = 0;
 DAT_20001f04 = 7;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)(byte)*param_4,*param_5);
 return;
}

/* @@ 0x08043764 sub_8043764 | 406B | hexrays | callers(7): sub_803C1F4, sub_804192E, sub_8041A7A, sub_8041B98, sub_8043A00 */
unsigned int __fastcall sub_8043764(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
 char *v8; // r8
 char v9; // r0
 int v10; // r1
 char v11; // r0
 char v12; // r0
 char v13; // r0
 char v14; // r0
 char v15; // r0
 char v16; // r0
 v8 = (char *)&dword_20001044 + 78 * a3;
 v9 = *a2 + 5;
 v10 = (unsigned __int8)v8[274];
 byte_20001F78 = v9;
 byte_20001F79 = a2[1] + 2;
 if ( v10 )
 {
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  sub_802FD28((int)(v8 + 275), 19);
  byte_20001F0C = v13;
  dword_20001F08 = (int)(v8 + 275);
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
 }
 else
 {
  byte_20001F7A = 63;
  byte_20001F7B = 12;
  sub_802FD28((int)(v8 + 275), 10);
  byte_20001F0C = v11;
  dword_20001F08 = (int)(v8 + 275);
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 76;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 48;
  byte_20001F7B = 12;
  sub_802FD28((int)(v8 + 285), 8);
  byte_20001F0C = v12;
  dword_20001F08 = (int)(v8 + 285);
  byte_20001F0D = 2;
  byte_20001F04[0] = 7;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
 }
 byte_20001F78 = *a2 + 12;
 byte_20001F79 = a2[1] + 17;
 byte_20001F7A = 56;
 byte_20001F7B = 10;
 sub_802FD28((int)(v8 + 294), 10);
 byte_20001F0C = v14;
 dword_20001F08 = (int)(v8 + 294);
 byte_20001F0D = 2;
 byte_20001F04[0] = 2;
 sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
 byte_20001F78 = *a2 + 76;
 byte_20001F79 = a2[1] + 17;
 byte_20001F7A = 36;
 byte_20001F7B = 10;
 sub_802FD28((int)(v8 + 304), 6);
 byte_20001F0C = v15;
 dword_20001F08 = (int)(v8 + 304);
 byte_20001F0D = 0;
 byte_20001F04[0] = 2;
 sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
 byte_20001F78 = *a2 + 121;
 byte_20001F79 = a2[1] + 17;
 byte_20001F7A = 40;
 byte_20001F7B = 10;
 sub_802FD28((int)(v8 + 310), 8);
 byte_20001F0C = v16;
 dword_20001F08 = (int)(v8 + 310);
 byte_20001F0D = 2;
 byte_20001F04[0] = 2;
 return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}

/* @@ 0x080438FA sub_80438FA | 122B | hexrays | callers(1): sub_803C1F4 */
unsigned int __fastcall sub_80438FA(int a1, _BYTE *a2, int a3)
{
 char *v4; // r8
 char v5; // r0
 char v6; // r0
 byte_20001F04[0] = 7;
 byte_20001F78 = *a2 + 3;
 byte_20001F79 = a2[1] + 9;
 byte_20001F7A = 18;
 byte_20001F7B = 12;
 byte_20001F0D = 0;
 v4 = (char *)&dword_20001044 + 78 * a3;
 sub_802FD28((int)(v4 + 274), 3);
 byte_20001F0C = v5;
 dword_20001F08 = (int)(v4 + 274);
 sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
 byte_20001F78 = *a2 + 21;
 byte_20001F79 = a2[1] + 9;
 byte_20001F7A = -118;
 sub_802FD28((int)(v4 + 277), 23);
 byte_20001F0C = v6;
 dword_20001F08 = (int)(v4 + 277);
 return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}

/* @@ 0x0804397C sub_804397C | 132B | hexrays | callers(1): sub_803C1F4 */
int __fastcall sub_804397C(int a1, _BYTE *a2, int a3)
{
 char *v4; // r8
 char v5; // r0
 char v6; // r0
 byte_20001F78 = *a2 + 5;
 byte_20001F79 = a2[1] + 2;
 byte_20001F7A = 24;
 byte_20001F04[0] = 7;
 byte_20001F0D = 0;
 v4 = (char *)&dword_20001044 + 78 * a3;
 sub_802FD28((int)(v4 + 274), 4);
 byte_20001F0C = v5;
 dword_20001F08 = (int)(v4 + 274);
 sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
 byte_20001F78 = *a2 + 31;
 byte_20001F79 = a2[1] + 2;
 byte_20001F7A = -124;
 byte_20001F7B = 12;
 byte_20001F04[0] = 3;
 byte_20001F0D = 0;
 sub_802FD28((int)(v4 + 278), 70);
 byte_20001F0C = v6;
 dword_20001F08 = (int)(v4 + 278);
 return sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
}

/* @@ 0x08043A00 sub_8043A00 | 270B | ghidra | callers(1): sub_803C1F4 */
void sub_8043A00(undefined4 param_1,char *param_2,uint param_3,byte *param_4,char *param_5)
{
 int iVar1;
 uint uVar2;
 undefined4 *puVar3;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x98;
 DAT_20001f0d = 0;
 sub_8040B4C(0x20001ea0,0x14,0x20);
 DAT_20001ea0 = 0x2a;
 iVar1 = (param_3 & 0xff) * 0x4e;
 if ((&DAT_20001156)[iVar1] == '\x01') {
  DAT_20001f04 = 3;
  puVar3 = (undefined4 *)(iVar1 + 0x20001167);
  if ((&DAT_2000116f)[iVar1] == '\x01') {
   uVar2 = 8;
LAB_08043a82:
   sub_8030688((undefined4 *)&DAT_20001ea1,puVar3,uVar2);
   uVar2 = sub_802FD28(0x20001ea0,0x14);
   DAT_20001f0c = (undefined1)uVar2;
   puVar3 = (undefined4 *)&DAT_20001ea0;
   goto LAB_08043a9e;
  }
  uVar2 = 8;
 }
 else {
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  puVar3 = (undefined4 *)(&DAT_20001157 + iVar1);
  if ((&DAT_2000116f)[iVar1] == '\x01') {
   uVar2 = 0x10;
   goto LAB_08043a82;
  }
  uVar2 = 0x10;
 }
 uVar2 = sub_802FD28((int)puVar3,uVar2);
 DAT_20001f0c = (undefined1)uVar2;
LAB_08043a9e:
 DAT_20001f08 = puVar3;
 sub_803E4F4(0,param_3 & 0xff,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 if ((&DAT_20001156)[iVar1] == '\x01') {
  return;
 }
 DAT_20001f78 = *param_2 + 'Q';
 DAT_20001f79 = param_2[1] + '\x12';
 DAT_20001f7a = 0x30;
 DAT_20001f04 = 1;
 DAT_20001f0d = 0;
 uVar2 = sub_802FD28(iVar1 + 0x20001167,8);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = (undefined4 *)(iVar1 + 0x20001167);
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08043B1C sub_8043B1C | 412B | ghidra | callers(1): sub_803C1F4 | strings: [  ] */
void sub_8043B1C(undefined4 param_1,char *param_2,uint param_3,undefined4 param_4,byte *param_5,
        char *param_6)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 uint uVar4;
 byte *pbVar5;
 bool bVar6;
 undefined1 auStack_30 [8];
 uint local_28;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0xc;
 DAT_20001f7b = 0xc;
 DAT_20001f04 = '\a';
 DAT_20001f0d = 0;
 iVar3 = (param_3 & 0xff) * 0x4e;
 local_28 = param_3;
 uVar1 = sub_802FD28((int)(&DAT_20001156 + iVar3),2);
 DAT_20001f0c = (undefined1)uVar1;
 DAT_20001f08 = &DAT_20001156 + iVar3;
 sub_803A5D4(&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 pbVar5 = &DAT_20001158 + iVar3;
 pcVar2 = sub_802FBA8((char *)pbVar5);
 DAT_20001f78 = *param_2 + '\x13';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x72;
 DAT_20001f7b = 0xc;
 DAT_20001f0d = 0;
 if (DAT_20001f04 == '\x03') {
  iVar3 = sub_803071C(*(uint **)(pcVar2 + 4));
  DAT_20001f0c = (undefined1)iVar3;
  DAT_20001f08 = *(byte **)(pcVar2 + 4);
 }
 else {
  if (*pcVar2 != '\0') {
   DAT_20001f04 = '\x06';
  }
  iVar3 = sub_803071C(*(uint **)(pcVar2 + 8));
  DAT_20001f0c = (undefined1)iVar3;
  DAT_20001f08 = *(byte **)(pcVar2 + 8);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
 sub_803A65E(&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 DAT_20001f78 = *param_2 + 'p';
 DAT_20001f79 = param_2[1] + '\x0f';
 DAT_20001f7a = 0x18;
 DAT_20001f7b = 0xc;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 uVar1 = sub_802FD28(0x8043cbc,5);
 DAT_20001f0c = (undefined1)uVar1;
 DAT_20001f08 = &DAT_08043cbc;
 sub_803A5D4(&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 DAT_20001f78 = *param_2 + 'v';
 DAT_20001f79 = param_2[1] + '\x11';
 DAT_20001f7a = 0xc;
 DAT_20001f7b = 7;
 DAT_20001f04 = 1;
 DAT_20001f0d = 1;
 uVar1 = sub_802FD28((int)pbVar5,2);
 DAT_20001f0c = (undefined1)uVar1;
 DAT_20001f08 = pbVar5;
 sub_803A5D4(&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 DAT_20001f78 = *param_2 + 0x8b;
 DAT_20001f79 = param_2[1] + 5;
 DAT_20001f7a = 0x15;
 DAT_20001f7b = 0x13;
 uVar4 = (param_3 & 0xff) + 1;
 uVar1 = (uint)DAT_200010d9;
 bVar6 = uVar1 != uVar4;
 if (bVar6) {
  uVar1 = (uint)DAT_200010d8;
 }
 if (!bVar6 || uVar1 == uVar4) {
  sub_802FBE8((uint)DAT_20001f78,(uint)DAT_20001f79,0x15,0x13,1);
 }
 sub_802F358((uint)(byte)(*param_2 + 0x8d),(uint)(byte)(param_2[1] + 7),pbVar5,0,
       (uint)(!bVar6 || uVar1 == uVar4));
 return;
}

/* @@ 0x08043CC4 sub_8043CC4 | 584B | ghidra | callers(1): sub_803C1F4 */
void sub_8043CC4(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 char *pcVar2;
 undefined *puVar3;
 undefined *puVar4;
 int iVar5;
 uint uVar6;
 bool bVar7;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x7e;
 DAT_20001f0d = 0;
 uVar6 = local_28 & 0xff;
 iVar5 = uVar6 * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar5 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar5 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar5 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar5 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar5 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar5 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar5 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar5 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)
          (&UNK_08065848 + (uint)*(ushort *)(iVar5 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E(&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\n';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x7e;
 DAT_20001f7b = 0xc;
 pcVar2 = sub_802FBA8((char *)(iVar5 + 0xc));
 DAT_20001f0d = 2;
 if (DAT_20001f04 == '\x03') {
  iVar1 = sub_803071C(*(uint **)(pcVar2 + 4));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)(pcVar2 + 4);
 }
 else {
  if (*pcVar2 != '\0') {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(pcVar2 + 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)(pcVar2 + 8);
 }
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E(&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + 0x8b;
 DAT_20001f79 = param_3[1] + 5;
 DAT_20001f7a = 0x15;
 DAT_20001f7b = 0x13;
 puVar3 = (undefined *)(uVar6 + 1);
 puVar4 = &DAT_20001044;
 bVar7 = (undefined *)(uint)DAT_200010d9 != puVar3;
 if (bVar7) {
  puVar4 = (undefined *)(uint)DAT_200010d8;
 }
 if (!bVar7 || puVar4 == puVar3) {
  sub_802FBE8((uint)DAT_20001f78,(uint)DAT_20001f79,0x15,0x13,1);
 }
 sub_802F358((uint)(byte)(*param_3 + 0x8d),(uint)(byte)(param_3[1] + 7),(byte *)(iVar5 + 0xc),1,
       (uint)(!bVar7 || puVar4 == puVar3));
 return;
}

/* @@ 0x08043F1C sub_8043F1C | 556B | hexrays | callers(1): sub_803C1F4 */
unsigned __int8 *__fastcall sub_8043F1C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
 int v9; // r7
 char *v10; // r0
 int v11; // r9
 int v12; // r10
 int v13; // r7
 int v14; // r0
 bool v15; // zf
 int v16; // r2
 int v17; // r3
 unsigned __int8 *result; // r0
 bool v19; // [sp+8h] [bp-38h] BYREF
 int v20; // [sp+Ch] [bp-34h]
 int v21; // [sp+14h] [bp-2Ch]
 int v22; // [sp+18h] [bp-28h]
 v21 = a1;
 v22 = a4;
 v20 = a4;
 v9 = 25 * a4;
 v10 = (char *)&dword_20001044 + 25 * a4;
 v11 = (unsigned __int8)v10[51];
 v12 = (unsigned __int8)v10[52];
 sub_80404A6(byte_20001F04, 0, &v19);
 byte_20001F78 = *a3 + 28;
 byte_20001F79 = a3[1] + 9;
 byte_20001F7A = -124;
 byte_20001F7B = 12;
 byte_20001F0D = 0;
 v13 = v9 + v21;
 if ( a2 == 1 )
 {
  if ( byte_20001F04[0] == 7
   && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v13 + 11) + 20 * *(unsigned __int8 *)(v13 + 10) + 2) )
  {
   byte_20001F04[0] = 6;
  }
  byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                        + 1280 * *(unsigned __int8 *)(v13 + 11)
                        + 5 * *(unsigned __int8 *)(v13 + 10)
                        + 2 * a5
                        + 2));
  v14 = *((_DWORD *)&unk_805B75C
     + 1280 * *(unsigned __int8 *)(v13 + 11)
     + 5 * *(unsigned __int8 *)(v13 + 10)
     + 2 * a5
     + 2);
 }
 else if ( a2 == 2 )
 {
  if ( byte_20001F04[0] == 7
   && byte_80559A4[0x2000 * *(unsigned __int8 *)(v13 + 11) + 7 + 32 * *(unsigned __int8 *)(v13 + 10)] )
  {
   byte_20001F04[0] = 6;
  }
  byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                         * *(unsigned __int8 *)(v13 + 11)
                                         + 16
                                         + 32 * *(unsigned __int8 *)(v13 + 10)
                                         + 8 * a5]);
  v14 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v13 + 11)
                + 16
                + 32 * *(unsigned __int8 *)(v13 + 10)
                + 8 * a5];
 }
 else
 {
  if ( byte_20001F04[0] == 7
   && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v13 + 11) + 12 * *(unsigned __int8 *)(v13 + 10) + 1) )
  {
   byte_20001F04[0] = 6;
  }
  byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                        + 768 * *(unsigned __int8 *)(v13 + 11)
                        + 3 * *(unsigned __int8 *)(v13 + 10)
                        + a5
                        + 1));
  v14 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v13 + 11) + 3 * *(unsigned __int8 *)(v13 + 10) + a5 + 1);
 }
 dword_20001F08 = v14;
 sub_803E4F4(0, (unsigned __int8)v22, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
 sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
 byte_20001F78 = *a3 + 5;
 byte_20001F79 = a3[1] + 5;
 byte_20001F7A = 19;
 byte_20001F7B = 19;
 v15 = (unsigned __int8)byte_200010D9 == v20 + 1;
 if ( (unsigned __int8)byte_200010D9 != v20 + 1 )
  v15 = (unsigned __int8)byte_200010D8 == v20 + 1;
 if ( !v15 )
  return sub_8040476((unsigned __int8 *)&byte_20001F78, v11, v12, 0);
 if ( v11 )
 {
  sub_802FBE8((unsigned __int8)(*a3 + 1), (unsigned __int8)(a3[1] + 1), (unsigned __int8)(a3[2] - 2), 27, 1);
  result = (unsigned __int8 *)sub_803A48C((unsigned __int8 *)&byte_20001F78, 22, v16, v17);
  if ( v12 )
   return sub_803C078(byte_20001F78 + 1, byte_20001F79 + 1, (int)&unk_804CF38, 0);
 }
 else
 {
  sub_8040476((unsigned __int8 *)&byte_20001F78, 0, v12, 0);
  return (unsigned __int8 *)sub_802FBE8(
                (unsigned __int8)(*a3 + 1),
                (unsigned __int8)(a3[1] + 1),
                (unsigned __int8)(a3[2] - 2),
                27,
                1);
 }
 return result;
}

/* @@ 0x0804414C sub_804414C | 510B | ghidra | callers(1): sub_803C1F4 */
void sub_804414C(int param_1,char *param_2,uint param_3,int param_4,byte *param_5,char *param_6)
{
 byte bVar1;
 ushort uVar2;
 undefined *puVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 uint uVar7;
 uint *puVar8;
 undefined1 auStack_30 [4];
 char *local_2c;
 uint local_28;
 uVar7 = 0;
 local_2c = param_2;
 local_28 = param_3;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 iVar6 = (local_28 & 0xff) * 0x19 + param_1;
 if (*(ushort *)(iVar6 + 10) < 0x104) {
  if (DAT_20001f04 == '\a') {
   puVar3 = &DAT_080559a4 + (uint)*(ushort *)(iVar6 + 10) * 0x20;
   goto LAB_080441a6;
  }
 }
 else if (DAT_20001f04 == '\a') {
  puVar3 = &DAT_08057a04;
LAB_080441a6:
  if (puVar3[7] != '\0') {
   DAT_20001f04 = '\x06';
  }
 }
 DAT_20001f78 = *local_2c + '\x05';
 DAT_20001f79 = local_2c[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0;
 DAT_20001f0d = 0;
 if (*(ushort *)(iVar6 + 10) < 0x104) {
  iVar4 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar6 + 10) * 0x20 + param_4 * 8));
  DAT_20001f0c = (undefined1)iVar4;
  puVar8 = *(uint **)(&UNK_080559b4 + (uint)*(ushort *)(iVar6 + 10) * 0x20 + param_4 * 8);
 }
 else {
  puVar8 = *(uint **)(&DAT_08057a14 + param_4 * 8);
  iVar4 = sub_803071C(puVar8);
  DAT_20001f0c = (undefined1)iVar4;
 }
 DAT_20001f08 = puVar8;
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 uVar2 = *(ushort *)(iVar6 + 10);
 if (param_4 != 0) {
  if (uVar2 < 0x104) {
   iVar4 = (uint)*(ushort *)(iVar6 + 10) << 5;
  }
  else {
   iVar4 = 0x2060;
  }
  uVar7 = (uint)(byte)((&DAT_080559a4)[iVar4] + 1);
 }
 if (uVar2 < 0x104) {
  if (DAT_20001f04 != '\a') goto LAB_080442a4;
  puVar3 = &DAT_080559a4 + (uint)*(ushort *)(iVar6 + 10) * 0x20;
 }
 else {
  if (DAT_20001f04 != '\a') goto LAB_080442a4;
  puVar3 = &DAT_08057a04;
 }
 if (puVar3[8] != '\0') {
  DAT_20001f04 = '\x06';
 }
LAB_080442a4:
 if (*(char *)(iVar6 + 0xc) != -1) {
  DAT_20001f78 = *local_2c + '\x05';
  DAT_20001f79 = local_2c[1] + '\x10';
  DAT_20001f7a = 0x9c;
  DAT_20001f7b = 0;
  DAT_20001f0d = 2;
  iVar4 = uVar7 + *(byte *)(iVar6 + 0xc);
  if (*(ushort *)(iVar6 + 10) < 0x104) {
   DAT_20001f08 = *(uint **)(*(int *)(&LAB_080559c0 + (uint)*(ushort *)(iVar6 + 10) * 0x20) +
               iVar4 * 4);
   bVar1 = *(byte *)(iVar6 + 0xc);
   iVar5 = *(int *)(&LAB_080559c0 + (uint)*(ushort *)(iVar6 + 10) * 0x20);
  }
  else {
   iVar5 = 0;
   DAT_20001f08 = *(uint **)(iVar4 * 4);
   bVar1 = *(byte *)(iVar6 + 0xc);
  }
  iVar6 = sub_803071C(*(uint **)(iVar5 + (uVar7 + bVar1) * 4));
  DAT_20001f0c = (undefined1)iVar6;
  sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
  sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 }
 return;
}

/* @@ 0x08044354 sub_8044354 | 444B | ghidra | callers(1): sub_803C1F4 */
void sub_8044354(int param_1,char *param_2,uint param_3,int param_4,byte *param_5,char *param_6)
{
 byte bVar1;
 undefined *puVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 uint uVar6;
 uint *puVar7;
 undefined1 auStack_30 [4];
 char *local_2c;
 uint local_28;
 uVar6 = 0;
 local_2c = param_2;
 local_28 = param_3;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 iVar5 = (local_28 & 0xff) * 0x19 + param_1;
 if (*(ushort *)(iVar5 + 10) < 0x104) {
  if (DAT_20001f04 != '\a') goto LAB_080443b4;
  puVar2 = &DAT_080559a4 + (uint)*(ushort *)(iVar5 + 10) * 0x20;
 }
 else {
  if (DAT_20001f04 != '\a') goto LAB_080443b4;
  puVar2 = &DAT_08057a04;
 }
 if (puVar2[7] != '\0') {
  DAT_20001f04 = '\x06';
 }
LAB_080443b4:
 DAT_20001f78 = *local_2c + '\x05';
 DAT_20001f79 = local_2c[1] + '\x02';
 DAT_20001f7a = 0x9c;
 if (*(ushort *)(iVar5 + 10) < 0x104) {
  iVar3 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar5 + 10) * 0x20 + param_4 * 8));
  DAT_20001f0c = (undefined1)iVar3;
  puVar7 = *(uint **)(&UNK_080559b4 + (uint)*(ushort *)(iVar5 + 10) * 0x20 + param_4 * 8);
 }
 else {
  puVar7 = *(uint **)(&DAT_08057a14 + param_4 * 8);
  iVar3 = sub_803071C(puVar7);
  DAT_20001f0c = (undefined1)iVar3;
 }
 DAT_20001f08 = puVar7;
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 if (param_4 != 0) {
  if (*(ushort *)(iVar5 + 10) < 0x104) {
   iVar3 = (uint)*(ushort *)(iVar5 + 10) << 5;
  }
  else {
   iVar3 = 0x2060;
  }
  uVar6 = (uint)(byte)((&DAT_080559a4)[iVar3] + 1);
 }
 if (*(char *)(iVar5 + 0xc) != -1) {
  DAT_20001f78 = *local_2c + '\x11';
  DAT_20001f79 = local_2c[1] + '\x0f';
  DAT_20001f7a = 0x90;
  iVar3 = *(byte *)(iVar5 + 0xc) + uVar6;
  if (*(ushort *)(iVar5 + 10) < 0x104) {
   DAT_20001f08 = *(uint **)(*(int *)(&LAB_080559c0 + (uint)*(ushort *)(iVar5 + 10) * 0x20) +
               iVar3 * 4);
   bVar1 = *(byte *)(iVar5 + 0xc);
   iVar4 = *(int *)(&LAB_080559c0 + (uint)*(ushort *)(iVar5 + 10) * 0x20);
  }
  else {
   iVar4 = 0;
   DAT_20001f08 = *(uint **)(iVar3 * 4);
   bVar1 = *(byte *)(iVar5 + 0xc);
  }
  iVar5 = sub_803071C(*(uint **)(iVar4 + (bVar1 + uVar6) * 4));
  DAT_20001f0c = (undefined1)iVar5;
  sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
  sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 }
 return;
}

/* @@ 0x08044514 sub_8044514 | 296B | ghidra | callers(1): sub_803C1F4 */
void sub_8044514(undefined4 param_1,char *param_2,int param_3)
{
 char cVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 byte *pbVar5;
 byte local_24 [8];
 local_24[0] = 0;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x12;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 uVar2 = sub_802FD28((int)(&DAT_20001156 + param_3 * 0x4e),3);
 DAT_20001f0c = (byte)uVar2;
 DAT_20001f08 = &DAT_20001156 + param_3 * 0x4e;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f78 = *param_2 + '\x19';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x8a;
 DAT_20001f7b = '\f';
 DAT_20001f04 = 3;
 pbVar5 = &DAT_20001159 + param_3 * 0x4e;
 uVar3 = sub_802FD28((int)pbVar5,0x18);
 cVar1 = DAT_20001f78;
 DAT_20001f0c = (byte)uVar3;
 DAT_20001f08 = pbVar5;
 sub_802FD88((uint)DAT_20001f04,pbVar5,uVar3,DAT_20001f7a,(char *)local_24);
 uVar2 = (uint)local_24[0];
 if (uVar3 <= local_24[0]) {
  uVar2 = uVar3;
 }
 local_24[0] = (byte)uVar2;
 if (local_24[0] != 0) {
  DAT_20001f79 = DAT_20001f7b + '\x01' + DAT_20001f79;
  uVar4 = uVar3 - (uVar2 & 0xff);
  DAT_20001f78 = cVar1;
  sub_802FD88((uint)DAT_20001f04,pbVar5 + (uVar2 & 0xff),(uint)DAT_20001f0c,DAT_20001f7a,
        (char *)local_24);
  uVar3 = uVar4 & 0xff;
  if (uVar3 <= local_24[0]) {
   local_24[0] = (byte)uVar4;
  }
  if (local_24[0] != 0) {
   DAT_20001f79 = DAT_20001f7b + '\x01' + DAT_20001f79;
   uVar3 = uVar3 - local_24[0];
   DAT_20001f78 = cVar1;
  }
 }
 if ((uVar3 & 0xff) == 0) {
  DAT_20001f78 = *param_2 + '\x19';
  DAT_20001f79 = param_2[1] + '\x02';
  DAT_20001f7a = 0x8a;
  DAT_20001f7b = '\f';
  DAT_20001f0d = 0;
  sub_803A76A((byte *)&DAT_20001f78,&DAT_20001f04,2,'\x01');
 }
 return;
}

/* @@ 0x0804463C sub_804463C | 216B | ghidra | callers(1): sub_803C1F4 */
void sub_804463C(undefined4 param_1,char *param_2,int param_3,undefined4 param_4,byte *param_5,
        char *param_6)
{
 int iVar1;
 uint uVar2;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f7a = 0x12;
 DAT_20001f0d = 0;
 DAT_20001f04 = 7;
 iVar1 = param_3 * 0x4e;
 uVar2 = sub_802FD28((int)(&DAT_20001156 + iVar1),3);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = &DAT_20001156 + iVar1;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f0d = 0;
 DAT_20001f0e = 0;
 sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
 DAT_20001f78 = *param_2 + '\x19';
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f7a = 0x66;
 DAT_20001f08 = &DAT_20001159 + iVar1;
 uVar2 = sub_802FD28((int)DAT_20001f08,0x10);
 DAT_20001f0c = (undefined1)uVar2;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 DAT_20001f78 = *param_2 + -0x78;
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f7a = 0x18;
 DAT_20001f0d = 2;
 DAT_20001f04 = 7;
 uVar2 = sub_802FD28((int)(&DAT_20001169 + iVar1),4);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = &DAT_20001169 + iVar1;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08044718 sub_8044718 | 430B | ghidra | callers(1): sub_803C1F4 */
void sub_8044718(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 int iVar4;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar4 = (local_28 & 0xff) * 0x19;
 iVar3 = param_1 + iVar4;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar3 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar3 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar3 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\'';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x3a;
 DAT_20001f04 = 3;
 DAT_20001f0d = 0;
 uVar2 = sub_802FD28((int)(&DAT_20001077 + iVar4),8);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = &DAT_20001077 + iVar4;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 return;
}

/* @@ 0x080448D4 sub_80448D4 | 918B | ghidra | callers(1): sub_803C1F4 */
void sub_80448D4(int param_1,uint param_2,char *param_3,int param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int extraout_r0;
 int extraout_r0_00;
 uint uVar2;
 int iVar3;
 int iVar4;
 undefined1 auStack_30 [4];
 uint local_2c;
 char *local_28;
 local_2c = param_2;
 local_28 = param_3;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *local_28 + '\x05';
 DAT_20001f79 = local_28[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar4 = param_4 * 0x19;
 iVar3 = param_1 + iVar4;
 if ((local_2c & 0xff) == 1) {
  if ((DAT_20001f04 == 7) && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar3 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = 6;
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8);
 }
 else if ((local_2c & 0xff) == 2) {
  if ((DAT_20001f04 == 7) && ((&DAT_080559ab)[(uint)*(ushort *)(iVar3 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = 6;
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == 7) && ((&DAT_08065845)[(uint)*(ushort *)(iVar3 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = 6;
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,param_4,&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *local_28 + '\x11';
 DAT_20001f79 = local_28[1] + '\x0f';
 DAT_20001f7a = 0x90;
 switch(*(undefined1 *)(iVar3 + 0xc)) {
 case 0:
  sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
  if (DAT_20001f04 == 7) {
   DAT_20001f04 = 6;
  }
  DAT_20001f0d = 2;
  break;
 case 1:
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  DAT_20001f0d = 2;
  break;
 case 2:
  uVar2 = sub_802FD28(iVar4 + 0x2000108b,2);
  sub_802FD88(7,(byte *)(iVar4 + 0x2000108b),uVar2,0,(char *)0x0);
  uVar2 = sub_802FD28((int)(&DAT_20001078 + iVar4),0x13);
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  sub_802FD88((uint)DAT_20001f04,&DAT_20001078 + iVar4,uVar2,0,(char *)0x0);
  if (extraout_r0_00 + extraout_r0 + 2 < 0x91) {
   DAT_20001f78 = *local_28 + '\x11';
   DAT_20001f7a = -0x72 - (char)extraout_r0_00;
   DAT_20001f04 = 7;
   DAT_20001f0d = 2;
   uVar2 = sub_802FD28(iVar4 + 0x2000108b,2);
   DAT_20001f0c = (undefined1)uVar2;
   DAT_20001f08 = (undefined1 *)(iVar4 + 0x2000108b);
   sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
   sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
   DAT_20001f78 = (*local_28 + -0x5f) - (char)extraout_r0_00;
   DAT_20001f0d = 2;
   iVar3 = extraout_r0_00;
  }
  else {
   DAT_20001f7a = 0xc;
   DAT_20001f04 = 7;
   DAT_20001f0d = 0;
   uVar2 = sub_802FD28(iVar4 + 0x2000108b,2);
   DAT_20001f0c = (undefined1)uVar2;
   DAT_20001f08 = (undefined1 *)(iVar4 + 0x2000108b);
   sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
   sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
   DAT_20001f78 = *local_28 + '\x1f';
   iVar3 = 0x82;
   DAT_20001f0d = 0;
  }
  DAT_20001f7a = (byte)iVar3;
  uVar2 = sub_802FD28((int)(&DAT_20001078 + iVar4),0x13);
  DAT_20001f0c = (undefined1)uVar2;
  goto LAB_08044c40;
 case 3:
  DAT_20001f0d = 2;
  DAT_20001f04 = 7;
  uVar2 = sub_802FD28((int)(&DAT_20001078 + iVar4),0x13);
  DAT_20001f0c = (undefined1)uVar2;
  DAT_20001f08 = &DAT_20001078 + iVar4;
  sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
  return;
 case 4:
  DAT_20001f78 = *local_28 + '\x11';
  DAT_20001f7a = 0xc;
  DAT_20001f04 = 7;
  DAT_20001f0d = 0;
  uVar2 = sub_802FD28(iVar4 + 0x2000108b,2);
  DAT_20001f0c = (undefined1)uVar2;
  DAT_20001f08 = (undefined1 *)(iVar4 + 0x2000108b);
  sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  DAT_20001f78 = *local_28 + '\x1f';
  DAT_20001f7a = 0x7e;
  DAT_20001f0d = 0;
  break;
 case 5:
  sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
  if (DAT_20001f04 == 7) {
   DAT_20001f04 = 6;
  }
  break;
 default:
  goto switchD_08044a70_default;
 }
 uVar2 = sub_802FD28((int)(&DAT_20001078 + iVar4),0x13);
 DAT_20001f0c = (undefined1)uVar2;
LAB_08044c40:
 DAT_20001f08 = &DAT_20001078 + iVar4;
 sub_803E4F4(4,param_4,&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_6,*param_7);
switchD_08044a70_default:
 return;
}

/* @@ 0x08044C6A sub_8044C6A | 58B | ghidra | callers(1): sub_803C1F4 */
void sub_8044C6A(undefined4 param_1,undefined4 param_2,char *param_3,int param_4,undefined4 param_5,
        undefined1 *param_6,undefined1 *param_7)
{
 uint uVar1;
 undefined1 auStack_20 [4];
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\t';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0xc;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_20);
 if (DAT_20001f04 == '\a') {
  DAT_20001f04 = '\x06';
 }
 DAT_20001f0d = 0;
 uVar1 = sub_802FD28((int)(&DAT_20001077 + param_4 * 0x19),0x14);
 DAT_20001f0c = (undefined1)uVar1;
 DAT_20001f08 = &DAT_20001077 + param_4 * 0x19;
 sub_803E4F4(0,param_4,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)(byte)*param_6,*param_7);
 return;
}

/* @@ 0x08044CA8 sub_8044CA8 | 114B | hexrays | callers(5): sub_803C1F4, sub_8043688, sub_8043710, sub_8044514, sub_8044C6A */
void __fastcall sub_8044CA8(int a1, int a2, _BYTE *a3, int a4, _BYTE *a5, char *a6)
{
 char *v7; // r9
 char v8; // r0
 byte_20001F78 = *a3 + 5;
 byte_20001F79 = a3[1] + 9;
 byte_20001F7A = -100;
 byte_20001F7B = 12;
 sub_80404A6(0, byte_20001F04, 0);
 byte_20001F0D = 0;
 v7 = (char *)&dword_20001044 + 25 * a4;
 sub_802FD28((int)(v7 + 51), 20);
 byte_20001F0C = v8;
 dword_20001F08 = (int)(v7 + 51);
 sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
 sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
}

/* @@ 0x08044D1A sub_8044D1A | 208B | ghidra | callers(1): sub_803C1F4 */
void sub_8044D1A(undefined4 param_1,undefined4 param_2,char *param_3,int param_4,byte *param_5,
        char *param_6)
{
 char cVar1;
 int iVar2;
 uint uVar3;
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\t';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0xc;
 DAT_20001f0d = 0;
 iVar2 = param_4 * 0x4e;
 cVar1 = (&DAT_20001156)[iVar2];
 if (cVar1 == '\0') {
  DAT_20001f7a = 0xc;
  DAT_20001f04 = 7;
  uVar3 = sub_802FD28((int)(&DAT_2000116a + iVar2),2);
  DAT_20001f0c = (undefined1)uVar3;
  DAT_20001f08 = &DAT_2000116a + iVar2;
  sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
  DAT_20001f78 = *param_3 + '\x13';
  DAT_20001f7a = 0x8a;
 }
 else {
  if (cVar1 == '\x01') {
   DAT_20001f04 = 7;
   uVar3 = sub_802FD28((int)(&DAT_20001157 + iVar2),0x13);
   DAT_20001f0c = (undefined1)uVar3;
   DAT_20001f08 = &DAT_20001157 + iVar2;
   sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
   return;
  }
  if (cVar1 != '\x02') {
   DAT_20001f0d = 0;
   DAT_20001f7a = 0x9c;
   DAT_20001f7b = 0xc;
   return;
  }
 }
 sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
 uVar3 = sub_802FD28((int)(&DAT_20001157 + iVar2),0x13);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = &DAT_20001157 + iVar2;
 sub_803E4F4(0,param_4,&DAT_20001f04,(uint)DAT_20001f7a,param_5,param_6);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_5,*param_6);
 return;
}

/* @@ 0x08044E0C sub_8044E0C | 46B | hexrays | callers(1): sub_80643B8 */
char *sub_8044E0C()
{
 char *result; // r0
 sub_803310C((int)&unk_20001EC8, 20);
 sub_803310C((int)&unk_20001EDC, 20);
 sub_803310C((int)&unk_20001EF0, 20);
 byte_20001FB2 = 0;
 byte_20001FB3 = 0;
 result = &byte_20001FAC;
 byte_20001FAD = 0;
 byte_20001FAC = 1;
 return result;
}

/* @@ 0x08044E3A sub_8044E3A | 298B | hexrays | callers(1): sub_8045078 */
char *sub_8044E3A()
{
 char *result; // r0
 _BYTE *v1; // r0
 int v2; // r1
 _BYTE *v3; // r0
 __int16 v4; // [sp+0h] [bp-8h]
 int v5; // [sp+0h] [bp-8h]
 __int16 v6; // [sp+0h] [bp-8h]
 result = &byte_20001FAC;
 if ( byte_20001FAC )
 {
  HIBYTE(v4) = HIBYTE(word_20001F10) + 1;
  LOBYTE(v4) = word_20001F10 + 1;
  word_20001F10 = v4;
  HIBYTE(v4) = HIBYTE(word_20001F12) + 1;
  LOBYTE(v4) = word_20001F12 + 1;
  word_20001F12 = v4;
  HIBYTE(v4) = HIBYTE(word_20001F14) + 1;
  LOBYTE(v4) = word_20001F14 + 1;
  word_20001F14 = v4;
  HIBYTE(v4) = HIBYTE(word_20001F16) + 1;
  LOBYTE(v4) = word_20001F16 + 1;
  word_20001F16 = v4;
  v5 = (unsigned __int16)word_20001F18;
  *(_WORD *)((char *)&v5 + 1) = (unsigned __int8)(HIBYTE(word_20001F18) + 1);
  LOBYTE(v5) = word_20001F18 + 1;
  word_20001F18 = v5;
  if ( (++byte_20001FAD & 1) == 0 )
  {
   HIBYTE(v6) = HIBYTE(word_20001F88) + 1;
   LOBYTE(v6) = word_20001F88 + 1;
   word_20001F88 = v6;
   v5 = (unsigned __int16)word_20001F8A;
   *(_WORD *)((char *)&v5 + 1) = (unsigned __int8)(HIBYTE(word_20001F8A) + 1);
   LOBYTE(v5) = word_20001F8A + 1;
   word_20001F8A = v5;
   if ( (byte_20001FAD & 3) == 0 )
   {
    v1 = &unk_20001EB4;
    v2 = 4;
    do
    {
     ++*v1;
     v3 = v1 + 1;
     ++*v3++;
     ++*v3++;
     ++*v3++;
     ++*v3;
     v1 = v3 + 1;
     --v2;
    }
    while ( v2 );
   }
  }
  return (char *)v5;
 }
 return result;
}

/* @@ 0x08044F64 sub_8044F64 | 162B | hexrays | callers(1): sub_8066AB6 */
char *sub_8044F64()
{
 unsigned int v0; // r6
 int v1; // r7
 char *result; // r0
 char v3; // r1
 unsigned __int8 *v4; // r2
 _BYTE *v5; // r3
 unsigned __int8 *v6; // r4
 unsigned __int8 *v7; // r5
 unsigned int v8; // r12
 int v9; // r7
 unsigned int v10; // r12
 if ( byte_20001FB2 )
  v0 = 125;
 else
  v0 = 62;
 v1 = 0;
 result = &byte_20001FB3;
 v3 = byte_20001FB3;
 v4 = (unsigned __int8 *)&unk_20001EB4;
 v5 = &unk_20001EDC;
 v6 = (unsigned __int8 *)&unk_20001EC8;
 v7 = (unsigned __int8 *)&unk_20001EF0;
 do
 {
  if ( *v4 >= v0 )
  {
   *v4 = 0;
   if ( *v5 )
   {
    --*v5;
   }
   else
   {
    v8 = *v6;
    if ( v8 < *v7 )
    {
     *v6 = v8 + 1;
     v3 = 1;
    }
   }
  }
  v9 = v1 + 1;
  if ( v4[1] >= v0 )
  {
   v4[1] = 0;
   if ( v5[1] )
   {
    --v5[1];
   }
   else
   {
    v10 = v6[1];
    if ( v10 < v7[1] )
    {
     v6[1] = v10 + 1;
     v3 = 1;
    }
   }
  }
  v1 = v9 + 1;
  v7 += 2;
  v6 += 2;
  v5 += 2;
  v4 += 2;
 }
 while ( v1 < 20 );
 byte_20001FB3 = v3;
 return result;
}

/* @@ 0x08045006 sub_8045006 | 6B | hexrays | callers(1): sub_803E438 */
char __fastcall sub_8045006(char result)
{
 byte_20001FB2 = result;
 return result;
}

/* @@ 0x0804500C sub_804500C | 30B | hexrays | callers(2): sub_803E4F4, sub_803E570 */
unsigned int __fastcall sub_804500C(unsigned int result, char a2, char a3)
{
 if ( result < 0x14 )
 {
  byte_20001EC8[result] = 0;
  byte_20001EDC[result] = a3;
  byte_20001EF0[result] = a2;
  byte_20001EB4[result] = 0;
 }
 return result;
}

/* @@ 0x0804502A sub_804502A | 26B | hexrays | callers(1): sub_803E438 */
unsigned int __fastcall sub_804502A(unsigned int result)
{
 if ( result < 0x14 )
 {
  byte_20001EC8[result] = -1;
  byte_20001EDC[result] = 0;
  byte_20001EF0[result] = 0;
  byte_20001EB4[result] = 0;
 }
 return result;
}

/* @@ 0x08045044 sub_8045044 | 14B | hexrays | callers(2): sub_803E4F4, sub_803E570 */
int __fastcall sub_8045044(unsigned int a1)
{
 int v1; // r1
 v1 = 0;
 if ( a1 < 0x14 )
  return (unsigned __int8)byte_20001EC8[a1];
 return v1;
}

/* @@ 0x08045078 sub_8045078 | 30B | hexrays | callers(1): App_SysTick_Handler */
char *sub_8045078()
{
 if ( (SYST_CSR & 0x10000) != 0 )
  sub_8033646();
 ++word_20001FAA;
 return sub_8044E3A();
}

/* @@ 0x08045096 sub_8045096 | 44B | hexrays | callers(1): sub_8040C28 */
int sub_8045096()
{
 int result; // r0
 SYST_CSR = 0;
 SYST_CVR = 0;
 sub_80450D0();
 SCB_SHPR3 = SCB_SHPR3 & 0xFFFFFF | 0xF0000000;
 sub_80450E4();
 SYST_RVR = 39319;
 result = 7;
 SYST_CSR = 7;
 return result;
}

/* @@ 0x080450D0 sub_80450D0 | 18B | hexrays | callers(1): sub_8045096 */
int sub_80450D0()
{
 if ( !sub_8040E72() )
  sub_8040E7C(1);
 return 0;
}

/* @@ 0x080450E4 sub_80450E4 | 58B | hexrays | callers(1): sub_8045096 */
int sub_80450E4()
{
 int v0; // r4
 unsigned int v1; // r5
 int v2; // r2
 v0 = 0;
 if ( sub_8040E72() == 1 )
 {
  v1 = sub_8040E86();
  sub_8040E7C(0);
  if ( !v1 && !(_BYTE)dword_20013440 && !HIBYTE(dword_20013440) && !HIBYTE(word_20013444) && byte_20013447 == 1 )
   return sub_8040C3C(0, HIBYTE(word_20013444), v2);
 }
 return v0;
}

/* @@ 0x08057A24 sub_8057A24 | 86B | hexrays | callers(0):  */
void sub_8057A24()
{
 char v0; // r0
 unsigned __int8 v1[4]; // [sp+0h] [bp-18h] BYREF
 unsigned __int8 v2[4]; // [sp+4h] [bp-14h] BYREF
 void *v3; // [sp+8h] [bp-10h]
 char v4; // [sp+Ch] [bp-Ch]
 char v5; // [sp+Dh] [bp-Bh]
 char v6; // [sp+Eh] [bp-Ah]
 v1[0] = 0;
 v1[1] = 103;
 v1[2] = -56;
 v1[3] = 8;
 v2[0] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v4 = v0;
 v3 = &unk_200010E2;
 v5 = 1;
 v6 = 0;
 if ( &unk_200010E2 )
  sub_803A8E2(v1, v2, 3);
 sub_803C10E();
}

