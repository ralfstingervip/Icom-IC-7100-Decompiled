/* @@ 0x08057A7A sub_8057A7A | 1130B | hexrays | callers(0):  | strings: 6.25k; 12.5k */
unsigned int sub_8057A7A()
{
 char v0; // r0
 int v1; // r2
 int v2; // r3
 int v3; // r6
 unsigned __int8 *v4; // r7
 unsigned __int8 *v5; // r8
 int *v6; // r9
 int *v7; // r10
 unsigned __int8 *v8; // r11
 int v9; // r1
 unsigned __int8 *v10; // r2
 int *v11; // r3
 int v12; // t1
 unsigned int result; // r0
 bool v14; // zf
 bool v15; // zf
 bool v16; // zf
 bool v17; // zf
 bool v18; // zf
 bool v19; // zf
 bool v20; // zf
 bool v21; // zf
 bool v22; // zf
 unsigned int v23; // r1
 unsigned int v24; // r0
 bool v25; // zf
 bool v26; // zf
 int v27; // [sp+0h] [bp-88h] BYREF
 int v28; // [sp+4h] [bp-84h] BYREF
 int v29; // [sp+8h] [bp-80h] BYREF
 unsigned __int8 v30; // [sp+Ch] [bp-7Ch] BYREF
 const char *v31; // [sp+10h] [bp-78h]
 char v32; // [sp+14h] [bp-74h]
 char v33; // [sp+15h] [bp-73h]
 char v34; // [sp+16h] [bp-72h]
 int v35; // [sp+18h] [bp-70h] BYREF
 int v36; // [sp+1Ch] [bp-6Ch] BYREF
 int v37; // [sp+20h] [bp-68h] BYREF
 _DWORD v38[3]; // [sp+24h] [bp-64h] BYREF
 _DWORD v39[3]; // [sp+30h] [bp-58h] BYREF
 char v40; // [sp+3Ch] [bp-4Ch] BYREF
 sub_802F0FA(0, 0x31u, 79);
 sub_802F0FA(0x30u, 0x31u, 79);
 sub_802F0FA(0x60u, 0x31u, 79);
 sub_802F0FA(0x90u, 0x31u, 79);
 sub_802F0FA(0x95u, 0x31u, 79);
 sub_802F0FA(0xC7u, 0x31u, 79);
 sub_802EEAC(0, 0x31u, 200);
 sub_802EEAC(0, 0x4Bu, 145);
 sub_802EEAC(0, 0x65u, 145);
 sub_802EEAC(0, 0x7Fu, 200);
 v30 = 3;
 v33 = 1;
 v34 = 0;
 LOWORD(v29) = 14593;
 strcpy((char *)&v29 + 2, "/");
 if ( byte_200010F6 )
 {
  v31 = (const char *)&unk_8057EFC;
  v32 = 3;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "19/", 3);
  v31 = (const char *)&unk_8057F18;
  v0 = 4;
 }
 else
 {
  v31 = (const char *)&unk_8057F00;
  v32 = 4;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "19/", 3);
  v31 = (const char *)&unk_8057EE4;
  v32 = 2;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "a9/", 3);
  v31 = (const char *)&unk_8057EE8;
  v32 = 2;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  LOWORD(v29) = 21249;
  BYTE2(v29) = 47;
  v31 = "6.25k";
  v32 = 5;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "1S/", 3);
  v31 = (const char *)&unk_8057EEC;
  v32 = 2;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "aS/", 3);
  v31 = (const char *)&unk_8057EF0;
  v32 = 3;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  LOWORD(v29) = 27905;
  BYTE2(v29) = 47;
  v31 = "12.5k";
  v32 = 5;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "1m/", 3);
  v31 = (const char *)&unk_8057EF4;
  v32 = 3;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  qmemcpy(&v29, "am/", 3);
  v31 = (const char *)&unk_8057EF8;
  v0 = 3;
 }
 v32 = v0;
 sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
 v28 = 1325805968;
 sub_803A884(&v28, 2u, (unsigned __int16)((unsigned __int8)byte_200010F6 + 1) | 0x100000000LL);
 v27 = 1328755093;
 sub_803A48C((unsigned __int8 *)&v27, 38, v1, v2);
 v39[0] = 422458263;
 v39[1] = 422465175;
 v39[2] = 355363223;
 ((void (*)(void))loc_80306A8)();
 v38[0] = 0;
 v38[1] = 0;
 v38[2] = 134528460;
 v37 = sub_8057F5C;
 v36 = *(_DWORD *)sub_8057F60;
 v35 = *(_DWORD *)sub_8057F64;
 v3 = 0;
 v4 = (unsigned __int8 *)&v35;
 v5 = (unsigned __int8 *)&v36;
 v6 = &v37;
 v7 = v38;
 v8 = (unsigned __int8 *)&v40;
 do
 {
  if ( *v4 == (unsigned __int8)byte_200010DB )
   v9 = 41;
  else
   v9 = 42;
  if ( *((_DWORD *)v8 + 1) )
   v10 = v8;
  else
   v10 = 0;
  if ( *v7 )
   v11 = v7;
  else
   v11 = 0;
  v12 = *v5++;
  v28 = v12;
  LOBYTE(v12) = *(_BYTE *)v6;
  v6 = (int *)((char *)v6 + 1);
  sub_803AA9A((unsigned __int8 *)&v39[v3++], v9, v10, v11, v12, v28);
  v8 += 12;
  ++v7;
  ++v4;
 }
 while ( v3 < 3 );
 result = (unsigned __int8)byte_200010F6;
 if ( !byte_200010F6 )
 {
  v14 = byte_200010DB == 51;
  if ( byte_200010DB != 51 )
   v14 = byte_200010F7 == 0;
  if ( v14 )
   sub_802FBE8(1u, 0x32u, 47, 25, 1);
  v15 = byte_200010DB == 52;
  if ( byte_200010DB != 52 )
   v15 = byte_200010F7 == 1;
  if ( v15 )
   sub_802FBE8(0x31u, 0x32u, 47, 25, 1);
  v16 = byte_200010DB == 53;
  if ( byte_200010DB != 53 )
   v16 = byte_200010F7 == 2;
  if ( v16 )
   sub_802FBE8(0x61u, 0x32u, 47, 25, 1);
  v17 = byte_200010DB == 54;
  if ( byte_200010DB != 54 )
   v17 = byte_200010F7 == 3;
  if ( v17 )
   sub_802FBE8(1u, 0x4Cu, 47, 25, 1);
  v18 = byte_200010DB == 55;
  if ( byte_200010DB != 55 )
   v18 = byte_200010F7 == 4;
  if ( v18 )
   sub_802FBE8(0x31u, 0x4Cu, 47, 25, 1);
  v19 = byte_200010DB == 56;
  if ( byte_200010DB != 56 )
   v19 = byte_200010F7 == 5;
  if ( v19 )
   sub_802FBE8(0x61u, 0x4Cu, 47, 25, 1);
  v20 = byte_200010DB == 57;
  if ( byte_200010DB != 57 )
   v20 = byte_200010F7 == 6;
  if ( v20 )
   sub_802FBE8(1u, 0x66u, 47, 25, 1);
  v21 = byte_200010DB == 58;
  if ( byte_200010DB != 58 )
   v21 = byte_200010F7 == 7;
  if ( v21 )
   sub_802FBE8(0x31u, 0x66u, 47, 25, 1);
  result = (unsigned __int8)byte_200010DB;
  v22 = byte_200010DB == 59;
  if ( byte_200010DB != 59 )
  {
   result = (unsigned __int8)byte_200010F7;
   v22 = byte_200010F7 == 8;
  }
  if ( !v22 )
   return result;
  v27 = 1;
  v23 = 102;
  v24 = 97;
  return sub_802FBE8(v24, v23, 47, 25, v27);
 }
 if ( byte_200010F6 == 1 )
 {
  v25 = byte_200010DB == 60;
  if ( byte_200010DB != 60 )
   v25 = byte_200010F7 == 9;
  if ( v25 )
   sub_802FBE8(1u, 0x32u, 47, 25, 1);
  result = (unsigned __int8)byte_200010DB;
  v26 = byte_200010DB == 61;
  if ( byte_200010DB != 61 )
  {
   result = (unsigned __int8)byte_200010F7;
   v26 = byte_200010F7 == 10;
  }
  if ( v26 )
  {
   v27 = 1;
   v23 = 50;
   v24 = 49;
   return sub_802FBE8(v24, v23, 47, 25, v27);
  }
 }
 return result;
}

/* @@ 0x08057F5C sub_8057F5C | 4B | hexrays | callers(0):  */
int __fastcall sub_8057F5C(int a1, int a2)
{
 return sub_8057F60(a1, a2, &STACK[0x2A8]);
}

/* @@ 0x08057F60 sub_8057F60 | 4B | hexrays | callers(0):  */
int __fastcall sub_8057F60(int a1, int a2, int a3)
{
 int v3; // r4
 int v4; // r7
 return sub_8057F64(a1, a2, a3, *(char *)(v4 + v3));
}

/* @@ 0x08057F64 sub_8057F64 | 4B | hexrays | callers(0):  */
int __fastcall sub_8057F64(int a1)
{
 return sub_8057F68(2 * a1);
}

/* @@ 0x08057F68 sub_8057F68 | 650B | hexrays | callers(0):  | strings: RTTY; DATA */
unsigned int sub_8057F68()
{
 int v0; // r2
 int v1; // r3
 int v2; // r1
 unsigned int result; // r0
 unsigned int v4; // r0
 __int16 v5; // r2
 unsigned int v6; // r1
 int v7; // [sp+0h] [bp-28h] BYREF
 unsigned __int8 v8[4]; // [sp+8h] [bp-20h] BYREF
 unsigned __int8 v9[4]; // [sp+Ch] [bp-1Ch] BYREF
 const char *v10; // [sp+10h] [bp-18h]
 char v11; // [sp+14h] [bp-14h]
 char v12; // [sp+15h] [bp-13h]
 char v13; // [sp+16h] [bp-12h]
 void *v14; // [sp+18h] [bp-10h] BYREF
 int v15; // [sp+1Ch] [bp-Ch] BYREF
 sub_802F0FA(0, 0x31u, 79);
 sub_802F0FA(0x32u, 0x31u, 79);
 sub_802F0FA(0x63u, 0x31u, 79);
 sub_802F0FA(0x94u, 0x31u, 79);
 sub_802F0FA(0xC7u, 0x31u, 79);
 sub_802EEAC(0, 0x31u, 200);
 sub_802EEAC(0, 0x4Bu, 149);
 sub_802EEAC(0, 0x65u, 149);
 sub_802EEAC(0, 0x7Fu, 200);
 v9[0] = 3;
 v12 = 1;
 v13 = 0;
 v8[0] = 1;
 qmemcpy(&v8[1], "91", 2);
 v10 = (const char *)&unk_805830C;
 v11 = 3;
 sub_803A5D4(v8, v9, 0);
 qmemcpy(v8, "390", 3);
 v10 = (const char *)&unk_8058310;
 v11 = 2;
 sub_803A5D4(v8, v9, 0);
 qmemcpy(v8, "d90", 3);
 v10 = "RTTY";
 v11 = 4;
 sub_803A5D4(v8, v9, 0);
 v8[0] = 1;
 qmemcpy(&v8[1], "S1", 2);
 v10 = (const char *)&unk_80583C8;
 v11 = 2;
 sub_803A5D4(v8, v9, 0);
 qmemcpy(v8, "3S0", 3);
 v10 = (const char *)&unk_80583CC;
 v11 = 2;
 sub_803A5D4(v8, v9, 0);
 qmemcpy(v8, "dS0", 3);
 v10 = (const char *)&unk_80583D0;
 v11 = 3;
 sub_803A5D4(v8, v9, 0);
 v8[0] = 1;
 qmemcpy(&v8[1], "m1", 2);
 v10 = (const char *)&unk_80583D4;
 v11 = 2;
 sub_803A5D4(v8, v9, 0);
 if ( byte_200010F6 )
 {
  qmemcpy(v8, "dm0", 3);
  v10 = "DATA";
  v11 = 4;
  sub_803A5D4(v8, v9, 0);
 }
 v7 = 355363223;
 sub_803A48C((unsigned __int8 *)&v7, 42, v0, v1);
 v2 = 42;
 v15 = 355363223;
 v14 = &unk_804BDCC;
 if ( byte_200010DB == 59 )
  v2 = 41;
 sub_803AA9A((unsigned __int8 *)&v15, v2, 0, (int *)&v14, 14, 4);
 result = (unsigned __int8)byte_200010DB;
 if ( byte_200010DB == 51 )
 {
  v4 = 1;
  v7 = 1;
  v5 = 49;
  v6 = 50;
 }
 else
 {
  if ( byte_200010DB != 52 )
  {
   switch ( byte_200010DB )
   {
    case '5':
     v7 = 1;
     v5 = 48;
     v6 = 50;
     break;
    case '6':
     v4 = 1;
     v7 = 1;
     v5 = 49;
     v6 = 76;
     return sub_802FBE8(v4, v6, v5, 25, v7);
    case '7':
     v7 = 1;
     v5 = 48;
     v6 = 76;
     v4 = 51;
     return sub_802FBE8(v4, v6, v5, 25, v7);
    case '9':
     v7 = 1;
     v5 = 48;
     v6 = 76;
     break;
    case '8':
     v4 = 1;
     v7 = 1;
     v5 = 49;
     v6 = 102;
     return sub_802FBE8(v4, v6, v5, 25, v7);
    case ':':
     v7 = 1;
     v5 = 48;
     v6 = 102;
     break;
    default:
     return result;
   }
   v4 = 100;
   return sub_802FBE8(v4, v6, v5, 25, v7);
  }
  v7 = 1;
  v5 = 48;
  v6 = 50;
  v4 = 51;
 }
 return sub_802FBE8(v4, v6, v5, 25, v7);
}

/* @@ 0x08058200 sub_8058200 | 268B | ghidra | callers(0):  */
void sub_8058200(void)
{
 char cVar1;
 uint uVar2;
 undefined *puVar3;
 byte bVar4;
 int iVar5;
 byte local_28 [4];
 undefined4 local_24;
 undefined1 *local_20;
 undefined1 local_1c;
 undefined1 local_1b;
 undefined1 local_1a;
 bVar4 = 0x22;
 local_28[0] = 0x97;
 local_28[1] = 0x69;
 local_28[2] = 0x2e;
 local_28[3] = 0x15;
 local_24._0_1_ = 0;
 local_20 = &DAT_200010f7;
 uVar2 = sub_802FD28(0x200010f7,8);
 local_1c = (undefined1)uVar2;
 local_1a = 0;
 if (local_20 != (undefined1 *)0x0) {
  if (DAT_200010f6 == '\x01') {
   puVar3 = &DAT_20001044;
   iVar5 = 8;
   do {
    sub_802E3E8((uint)(byte)puVar3[0xb3],(uint)bVar4,0x5f);
    cVar1 = '\t';
    if (puVar3[0xb3] == '.') {
     cVar1 = '\x02';
    }
    bVar4 = cVar1 + '\x02' + bVar4;
    puVar3 = puVar3 + 1;
    iVar5 = iVar5 + -1;
   } while (iVar5 != 0);
  }
  else if (DAT_200010f6 == '\0') {
   local_28[0] = 0x22;
   local_28[1] = 0x5f;
   local_28[2] = 9;
   local_28[3] = 0xd;
   local_24._0_1_ = 0;
   local_20 = &DAT_200010f7;
   uVar2 = sub_802FD28(0x200010f7,8);
   local_1c = (undefined1)uVar2;
   local_1a = 2;
   local_1b = 0x22;
   sub_803B1EC(local_28,&local_24);
   sub_802ED60(0x86,100,0);
  }
 }
 local_28[0] = 0;
 local_28[1] = 0x67;
 local_28[2] = 200;
 local_28[3] = 8;
 local_24._0_1_ = 2;
 uVar2 = sub_802FD28(0x200010e2,0x14);
 local_1c = (undefined1)uVar2;
 local_20 = &DAT_200010e2;
 local_1b = 1;
 local_1a = 0;
 sub_803A8E2(local_28,(byte *)&local_24,3,(undefined1 *)0x0);
 sub_803C10E();
 return;
}

/* @@ 0x08058314 sub_8058314 | 180B | ghidra | callers(0):  */
void sub_8058314(void)
{
 uint uVar1;
 byte local_20 [8];
 undefined *local_18;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 local_20[0] = 0;
 local_20[1] = 0x58;
 local_20[2] = 200;
 local_20[3] = 8;
 local_20[4] = 1;
 uVar1 = sub_802FD28(0x200010e2,0x14);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010e2;
 local_13 = 0;
 local_12 = 0;
 sub_803A8E2(local_20,local_20 + 4,1,(undefined1 *)0x0);
 local_20[4] = 1;
 local_13 = 0;
 local_12 = 0;
 local_20[0] = 1;
 local_20[1] = 0x5a;
 local_20[2] = 0;
 local_20[3] = 0;
 uVar1 = sub_802FD28(0x200010f6,0x21);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010f6;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 1;
 local_20[1] = 0x66;
 local_20[2] = 0;
 local_20[3] = 0;
 uVar1 = sub_802FD28(0x20001117,0x21);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_20001117;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 sub_803C10E();
 return;
}

/* @@ 0x080583D8 sub_80583D8 | 468B | ghidra | callers(0):  | strings: RTTY */
void sub_80583D8(void)
{
 uint uVar1;
 undefined4 extraout_r2;
 undefined4 extraout_r3;
 uint uVar2;
 byte local_20 [8];
 undefined *local_18;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 uVar2 = 0;
 local_20[0] = 0;
 local_20[1] = 0x58;
 local_20[2] = 200;
 local_20[3] = 8;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010e2,0x14);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010e2;
 local_13 = 0;
 local_12 = 0;
 sub_803A8E2(local_20,local_20 + 4,1,(undefined1 *)0x0);
 local_20[0] = 0x2b;
 local_20[1] = 0x61;
 local_20[2] = 0x22;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010f6,4);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010f6;
 local_13 = 1;
 local_12 = 0;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0x53;
 local_20[1] = 0x61;
 local_20[2] = 0x22;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010fa,4);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010fa;
 local_13 = 1;
 local_12 = 0;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0x7b;
 local_20[1] = 0x61;
 local_20[2] = 0x22;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010fe,4);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010fe;
 local_13 = 1;
 local_12 = 0;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 if (DAT_20001102 == 1) {
  local_20[0] = 0x2b;
 }
 else {
  if (DAT_20001102 == 0) {
LAB_0805850c:
   local_20[0] = 0;
   goto LAB_08058510;
  }
  if (DAT_20001102 == 3) {
   local_20[0] = 0x7b;
  }
  else {
   if (2 < DAT_20001102) goto LAB_0805850c;
   local_20[0] = 0x53;
  }
 }
 uVar2 = 0x25;
LAB_08058510:
 local_20[1] = 0x61;
 local_20[2] = 0x22;
 local_20[3] = 10;
 sub_803A48C(local_20,uVar2,extraout_r2,extraout_r3);
 switch(DAT_20001103) {
 case 0:
  local_14 = 4;
  local_18 = &DAT_080587a0;
  break;
 case 1:
  local_14 = 3;
  local_18 = &DAT_08058798;
  break;
 case 2:
  local_14 = 5;
  local_18 = &aRtty_0;
  break;
 case 3:
  local_14 = 3;
  local_18 = &DAT_08058790;
  break;
 case 4:
  local_14 = 3;
  local_18 = &DAT_08058794;
  break;
 case 5:
  local_14 = 4;
  local_18 = &DAT_0805879c;
  break;
 case 6:
  local_14 = 3;
  local_18 = &DAT_0805878c;
 }
 local_20[0] = 0xa2;
 local_20[1] = 0x5b;
 local_20[2] = 0x24;
 local_20[4] = 2;
 local_13 = 2;
 local_12 = 0;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 sub_803C10E();
 return;
}

/* @@ 0x080585AC sub_80585AC | 474B | hexrays | callers(0):  */
__int64 sub_80585AC()
{
 char v0; // r0
 char v1; // r0
 char v2; // r0
 char v3; // r0
 char v4; // r0
 char v5; // r0
 char v6; // r0
 unsigned __int8 v8; // [sp+0h] [bp-20h] BYREF
 char v9; // [sp+1h] [bp-1Fh]
 char v10; // [sp+2h] [bp-1Eh]
 char v11; // [sp+3h] [bp-1Dh]
 unsigned __int8 v12[4]; // [sp+4h] [bp-1Ch] BYREF
 char *v13; // [sp+8h] [bp-18h]
 char v14; // [sp+Ch] [bp-14h]
 char v15; // [sp+Dh] [bp-13h]
 char v16; // [sp+Eh] [bp-12h]
 v8 = 0;
 v9 = 88;
 v10 = -56;
 v11 = 8;
 v12[0] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v14 = v0;
 v13 = (char *)&unk_200010E2;
 v15 = 0;
 v16 = 0;
 if ( &unk_200010E2 )
  sub_803A8E2(&v8, v12, 1);
 sub_803C078(1u, 0x66u, (int)&unk_804BFF4, 0);
 v8 = 34;
 v9 = 101;
 v12[0] = 2;
 sub_802FD28((int)&byte_200010F6, 10);
 v14 = v1;
 v13 = &byte_200010F6;
 v15 = 0;
 sub_803A5D4(&v8, v12, 0);
 v8 = -103;
 v9 = 101;
 v10 = 18;
 sub_802FD28((int)&byte_20001101, 3);
 v14 = v2;
 v13 = &byte_20001101;
 v15 = 2;
 sub_803A5D4(&v8, v12, 0);
 v8 = -82;
 v9 = 101;
 sub_802FD28((int)&byte_20001104, 3);
 v14 = v3;
 v13 = &byte_20001104;
 v15 = 0;
 sub_803A5D4(&v8, v12, 0);
 v8 = 34;
 v9 = 115;
 v12[0] = 2;
 sub_802FD28((int)&byte_20001107, 10);
 v14 = v4;
 v13 = &byte_20001107;
 v15 = 0;
 sub_803A5D4(&v8, v12, 0);
 v8 = -103;
 v9 = 115;
 v10 = 18;
 sub_802FD28((int)&unk_20001112, 3);
 v14 = v5;
 v13 = (char *)&unk_20001112;
 v15 = 2;
 sub_803A5D4(&v8, v12, 0);
 v8 = -82;
 v9 = 115;
 sub_802FD28((int)&unk_20001115, 3);
 v14 = v6;
 v13 = (char *)&unk_20001115;
 v15 = 0;
 sub_803A5D4(&v8, v12, 0);
 v8 = 88;
 v9 = 102;
 v10 = 62;
 v11 = 7;
 sub_803A7F6(&v8, 0, (unsigned __int8)byte_20001100);
 v8 = 88;
 v9 = 116;
 v10 = 62;
 v11 = 7;
 return sub_803A7F6(&v8, 0, (unsigned __int8)byte_20001111);
}

/* @@ 0x080587A8 sub_80587A8 | 942B | hexrays | callers(0):  | strings: SSBD; RTTY */
unsigned int sub_80587A8()
{
 unsigned int v0; // r0
 int v1; // r2
 int v2; // r3
 _DWORD *v3; // r0
 int v4; // r2
 const char *v5; // r1
 int v6; // r0
 void *v7; // r1
 unsigned int result; // r0
 unsigned __int8 v9; // [sp+4h] [bp-4Ch] BYREF
 char v10; // [sp+5h] [bp-4Bh]
 char v11; // [sp+6h] [bp-4Ah]
 unsigned __int8 v12[4]; // [sp+8h] [bp-48h] BYREF
 char *v13; // [sp+Ch] [bp-44h]
 unsigned __int8 v14; // [sp+10h] [bp-40h]
 char v15; // [sp+11h] [bp-3Fh]
 char v16; // [sp+12h] [bp-3Eh]
 char v17; // [sp+14h] [bp-3Ch] BYREF
 char v18; // [sp+15h] [bp-3Bh] BYREF
 char v19; // [sp+16h] [bp-3Ah] BYREF
 char v20; // [sp+17h] [bp-39h] BYREF
 _BYTE v21[4]; // [sp+18h] [bp-38h] BYREF
 _DWORD v22[2]; // [sp+1Ch] [bp-34h] BYREF
 _BYTE v23[4]; // [sp+24h] [bp-2Ch] BYREF
 _BYTE v24[4]; // [sp+28h] [bp-28h] BYREF
 _BYTE v25[4]; // [sp+2Ch] [bp-24h] BYREF
 _BYTE v26[32]; // [sp+30h] [bp-20h] BYREF
 sub_8030648(v22, 5u);
 sub_803060C((int)v21, 3, 0x20u);
 sub_802EEAC(0, 0x58u, 200);
 v24[0] = byte_200010FC;
 v24[1] = byte_200010FD;
 v24[2] = byte_200010FE;
 v18 = byte_200010FF;
 sub_803C078(7u, 0x5Bu, 134409868, 0);
 v9 = 36;
 v10 = 91;
 v11 = 18;
 v12[0] = 2;
 v14 = 3;
 v13 = v24;
 sub_8030046(v24, 3);
 v15 = 2;
 v16 = 0;
 sub_803A5D4(&v9, v12, 0);
 v9 = 54;
 v10 = 91;
 v11 = 5;
 v12[0] = 2;
 v14 = 1;
 v13 = &v18;
 sub_8030046(&v18, 1);
 v15 = 0;
 v16 = 0;
 sub_803A5D4(&v9, v12, 0);
 v20 = byte_20001100;
 v25[0] = byte_20001101;
 v25[1] = byte_20001102;
 v25[2] = byte_20001103;
 v19 = byte_20001104;
 sub_803C078(7u, 0x66u, 134409876, 0);
 v9 = 30;
 v10 = 102;
 v11 = 5;
 v12[0] = 2;
 v14 = 1;
 v13 = &v20;
 sub_8030046(&v20, 1);
 v15 = 0;
 v16 = 0;
 sub_803A5D4(&v9, v12, 0);
 v9 = 36;
 v10 = 102;
 v11 = 18;
 v12[0] = 2;
 v14 = 3;
 v13 = v25;
 sub_8030046(v25, 3);
 v15 = 2;
 v16 = 0;
 sub_803A5D4(&v9, v12, 0);
 v9 = 54;
 v10 = 102;
 v11 = 5;
 v12[0] = 2;
 v14 = 1;
 v13 = &v19;
 sub_8030046(&v19, 1);
 v15 = 0;
 v16 = 0;
 sub_803A5D4(&v9, v12, 0);
 v0 = (unsigned __int8)byte_200010F7;
 v1 = v26[0] & 0x8F | (((v0 >> 6) & 1) << 6) | (32 * ((v0 >> 5) & 1)) | (16 * ((v0 >> 4) & 1));
 v26[0] = v26[0] & 0x8F | (((v0 & 0x40) != 0) << 6) | (32 * ((v0 & 0x20) != 0)) | (16 * ((v0 & 0x10) != 0));
 v26[1] = byte_200010F8;
 v26[2] = byte_200010F9;
 v26[3] = byte_200010FA;
 v26[4] = byte_200010FB;
 v26[0] = v26[0] & 0x7F | ((byte_200010F7 < 0) << 7);
 v9 = 99;
 v10 = 110;
 sub_803ADA8(&v9, v26, v1, v2);
 switch ( (unsigned __int8)byte_200010F6 >> 5 )
 {
  case 0:
   v3 = &loc_8058C84;
   goto LABEL_9;
  case 1:
   v4 = 5;
   v5 = "SSBD";
   goto LABEL_11;
  case 2:
   v4 = 3;
   v5 = (const char *)&loc_8058C88;
   goto LABEL_11;
  case 3:
   v4 = 5;
   v5 = "RTTY";
   goto LABEL_11;
  case 4:
   v4 = 3;
   v5 = (const char *)&loc_8058C8C;
   goto LABEL_11;
  case 5:
   v4 = 3;
   v5 = (const char *)&loc_8058C90;
   goto LABEL_11;
  case 6:
   v3 = &loc_8058C94;
LABEL_9:
   v22[0] = *v3;
   goto LABEL_12;
  default:
   v4 = 3;
   v5 = (const char *)&loc_8058C98;
LABEL_11:
   ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v22, v5, v4);
LABEL_12:
   v9 = -120;
   v10 = 91;
   v11 = 24;
   v15 = 2;
   v14 = (unsigned __int8)sub_803071C((unsigned __int8 *)v22);
   v13 = (char *)v22;
   v12[0] = 2;
   sub_803A5D4(&v9, v12, 0);
   v9 = -96;
   v10 = 91;
   v11 = 12;
   v15 = 0;
   v12[0] = 2;
   v6 = ((unsigned __int8)byte_200010F6 >> 3) & 3;
   switch ( v6 )
   {
    case 1:
     v7 = &loc_8058C9C;
     break;
    case 0:
     goto LABEL_19;
    case 3:
     v7 = &loc_8058CA4;
     break;
    default:
     v7 = &loc_8058CA0;
     break;
   }
   ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v21, v7, 3);
   v13 = v21;
   sub_803A5D4(&v9, v12, 0);
LABEL_19:
   v23[0] = byte_20001105;
   v23[1] = byte_20001106;
   v23[2] = byte_20001107;
   v17 = byte_20001108;
   sub_803C078(7u, 0x5Bu, 134409868, 0);
   v9 = -117;
   v10 = 102;
   v11 = 18;
   v12[0] = 2;
   v14 = 3;
   v13 = v23;
   sub_8030046(v23, 3);
   v15 = 2;
   v16 = 0;
   sub_803A5D4(&v9, v12, 0);
   v9 = -99;
   v10 = 102;
   v11 = 0;
   v12[0] = 2;
   v14 = 1;
   v13 = &v17;
   sub_8030046(&v17, 1);
   v15 = 0;
   v16 = 0;
   sub_803A5D4(&v9, v12, 0);
   sub_802EE58((unsigned __int8 *)0xAD, 0x65u);
   sub_803C10E();
   result = (unsigned __int8)byte_200010F7 << 25;
   if ( (byte_200010F7 & 0x40) != 0 )
    return sub_802FBE8(0x8Bu, 0x66u, 25, 9, 1);
   return result;
 }
}

/* @@ 0x08058B68 sub_8058B68 | 874B | hexrays | callers(2): sub_8058314, sub_805A2E8 */
void sub_8058B68()
{
 char v0; // r0
 int v1; // r0
 char v2; // r0
 char v3; // r0
 char v4[4]; // [sp+24h] [bp-1Ch] BYREF
 unsigned __int8 v5; // [sp+28h] [bp-18h] BYREF
 char *v6; // [sp+2Ch] [bp-14h]
 char v7; // [sp+30h] [bp-10h]
 char v8; // [sp+31h] [bp-Fh]
 char v9; // [sp+32h] [bp-Eh]
 v4[0] = 0;
 v4[1] = 88;
 v4[2] = -56;
 v4[3] = 8;
 v5 = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v7 = v0;
 v6 = (char *)&unk_200010E2;
 v8 = 0;
 v9 = 0;
 sub_803A8E2((unsigned __int8 *)v4, &v5, 1);
 sub_802FD28((int)&unk_200010E2, 20);
 v4[0] = sub_802FD88(2, (int)&unk_200010E2, v1, 0, 0) + 6;
 strcpy(&v4[1], "Zn");
 v5 = 2;
 sub_802FD28((int)&byte_200010F6, 20);
 v7 = v2;
 v6 = &byte_200010F6;
 v8 = 0;
 v9 = 0;
 sub_803A5D4((unsigned __int8 *)v4, &v5, 0);
 if ( byte_2000110A )
 {
  v4[0] = 88;
  v4[1] = 102;
  v4[2] = 62;
  v4[3] = 7;
  sub_803A7F6((unsigned __int8 *)v4, 0, (unsigned __int8)byte_2000110B);
 }
 strcpy(v4, "teP");
 v5 = 2;
 sub_802FD28((int)&unk_2000110C, 10);
 v7 = v3;
 v6 = (char *)&unk_2000110C;
 v8 = 2;
 v9 = 0;
 sub_803A5D4((unsigned __int8 *)v4, &v5, 0);
 sub_803C10E();
}

/* @@ 0x08058CAC sub_8058CAC | 550B | ghidra | callers(0):  */
void sub_8058CAC(void)
{
 uint uVar1;
 byte local_20 [8];
 undefined *local_18;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 local_20[0] = 0;
 local_20[1] = 0x58;
 local_20[2] = 200;
 local_20[3] = 8;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010e2,0x14);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010e2;
 local_13 = 0;
 local_12 = 0;
 sub_803A8E2(local_20,local_20 + 4,1,(undefined1 *)0x0);
 local_20[0] = 0x20;
 local_20[1] = 0x5a;
 local_20[2] = 0x5c;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010f6,0x12);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010f6;
 local_13 = 0;
 local_12 = 0;
 sub_8030046(&DAT_200010f6,uVar1);
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0x6a;
 local_20[1] = 0x5a;
 local_20[2] = 0x41;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x20001108,0xc);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_20001108;
 local_13 = 2;
 local_12 = 0;
 sub_8030046(&DAT_20001108,uVar1);
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0xad;
 local_20[1] = 0x5a;
 local_20[2] = 0x17;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x20001114,4);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_20001114;
 local_13 = 2;
 local_12 = 0;
 sub_8030046(&DAT_20001114,uVar1);
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0x26;
 local_20[1] = 0x65;
 local_20[2] = 0x38;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x20001118,10);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_20001118;
 local_13 = 2;
 local_12 = 0;
 sub_8030046(&DAT_20001118,uVar1);
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0x66;
 local_20[1] = 0x65;
 local_20[2] = 0x38;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x20001122,10);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_20001122;
 local_13 = 2;
 local_12 = 0;
 sub_8030046(&DAT_20001122,uVar1);
 sub_803A5D4(local_20,local_20 + 4,'\0');
 local_20[0] = 0x5f;
 local_20[1] = 0x65;
 local_20[2] = 6;
 local_20[3] = 0;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x2000112c,1);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_2000112c;
 local_13 = 0;
 local_12 = 0;
 sub_8030046(&DAT_2000112c,uVar1);
 sub_803A5D4(local_20,local_20 + 4,'\0');
 sub_803C10E();
 return;
}

/* @@ 0x08058ED2 sub_8058ED2 | 254B | hexrays | callers(1): sub_8058200 | strings: WIDE */
void sub_8058ED2()
{
 char v0; // r0
 unsigned __int8 v1; // r7
 const char *v2; // r4
 int v3; // r1
 char v4; // r0
 unsigned __int8 v5; // [sp+0h] [bp-28h] BYREF
 char v6[7]; // [sp+1h] [bp-27h] BYREF
 const char *v7; // [sp+8h] [bp-20h]
 char v8; // [sp+Ch] [bp-1Ch]
 char v9; // [sp+Dh] [bp-1Bh]
 char v10; // [sp+Eh] [bp-1Ah]
 v5 = 0;
 v6[0] = 88;
 v6[1] = -56;
 v6[2] = 8;
 v6[3] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v8 = v0;
 v7 = (const char *)&unk_200010E2;
 v9 = 0;
 v10 = 0;
 sub_803A8E2(&v5, (unsigned __int8 *)&v6[3], 1);
 sub_803C078(0x44u, 0x65u, (int)&unk_804C088, 0);
 v1 = byte_200010F7 + 68;
 if ( byte_200010F6 )
 {
  sub_803C078(byte_200010F7 + 63, 0x5Eu, (int)&unk_804C090, 0);
  sub_803C078(v1, 0x65u, (int)&unk_804C098, 0);
 }
 v5 = -93;
 strcpy(v6, "e\"");
 v6[3] = 2;
 v9 = 1;
 v10 = 0;
 if ( byte_200010F8 == 1 )
 {
  v2 = (const char *)&unk_80592B8;
  goto LABEL_13;
 }
 if ( byte_200010F8 )
 {
  if ( byte_200010F8 == 3 )
  {
   v2 = (const char *)&unk_80592BC;
  }
  else
  {
   if ( (unsigned __int8)byte_200010F8 < 3u )
   {
    v2 = "WIDE";
    v3 = 5;
LABEL_14:
    sub_802FD28((int)v2, v3);
    v8 = v4;
    v7 = v2;
    sub_803A5D4(&v5, (unsigned __int8 *)&v6[3], 0);
    goto LABEL_15;
   }
   if ( byte_200010F8 != 4 )
    goto LABEL_15;
   v2 = (const char *)&unk_80592C0;
  }
LABEL_13:
  v3 = 4;
  goto LABEL_14;
 }
LABEL_15:
 sub_803C10E();
}

/* @@ 0x08058FD8 sub_8058FD8 | 434B | hexrays | callers(0):  | strings: STEP */
unsigned __int8 *sub_8058FD8()
{
 char v0; // r0
 int v1; // r0
 int v2; // r2
 int v3; // r3
 int v4; // r3
 char v5; // r0
 int v6; // r1
 unsigned __int8 v8; // [sp+Ch] [bp-24h] BYREF
 char v9[7]; // [sp+Dh] [bp-23h] BYREF
 char *v10; // [sp+14h] [bp-1Ch]
 char v11; // [sp+18h] [bp-18h]
 char v12; // [sp+19h] [bp-17h]
 char v13; // [sp+1Ah] [bp-16h]
 void *v14; // [sp+1Ch] [bp-14h] BYREF
 v8 = 0;
 v9[0] = 88;
 v9[1] = -56;
 v9[2] = 8;
 v9[3] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v11 = v0;
 v10 = (char *)&unk_200010E2;
 v12 = 0;
 v13 = 0;
 sub_803A8E2(&v8, (unsigned __int8 *)&v9[3], 1);
 sub_803E128();
 v8 = -93;
 strcpy(v9, "[\"");
 v9[3] = 2;
 v12 = 1;
 v13 = 0;
 sub_802FD28((int)"STEP", 5);
 v11 = v1;
 v10 = "STEP";
 sub_8030046("STEP", v1);
 sub_803A5D4(&v8, (unsigned __int8 *)&v9[3], 0);
 v8 = -87;
 v9[0] = 101;
 v9[1] = 23;
 v9[2] = 0;
 v9[3] = 2;
 v12 = 2;
 v13 = 0;
 v11 = 4;
 v10 = &byte_200010FB;
 sub_8030046(&byte_200010FB, 4);
 sub_803A5D4(&v8, (unsigned __int8 *)&v9[3], 0);
 v9[1] = 38;
 v9[2] = 15;
 if ( byte_200010DB == 51 )
 {
  v8 = 1;
  v9[0] = 113;
  sub_803A48C(&v8, 41, v2, v3);
  v8 = 11;
  v9[0] = 116;
  if ( byte_200010F6 )
   v14 = &unk_804C170;
  else
   v14 = &unk_804C168;
  sub_803A74A(&v8, (int *)&v14, 1, v4);
 }
 else if ( byte_200010F6 )
 {
  sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C170, 10, 3);
 }
 else
 {
  sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C168, 10, 3);
 }
 v8 = -95;
 v9[0] = 113;
 v9[3] = 2;
 v12 = 1;
 v13 = 0;
 sub_802FD28((int)&unk_200010D6, 5);
 v11 = v5;
 v10 = (char *)&unk_200010D6;
 if ( byte_200010DB == 55 )
  v6 = 41;
 else
  v6 = 42;
 return sub_803AA9A(&v8, v6, (unsigned __int8 *)&v9[3], 0, 0, 0);
}

/* @@ 0x08059194 sub_8059194 | 290B | hexrays | callers(0):  */
__int64 __fastcall sub_8059194(int a1, int a2, int a3, int a4)
{
 int v4; // r3
 int v5; // r3
 int v6; // r3
 int v7; // r3
 int v8; // r3
 int v9; // r3
 _QWORD v11[2]; // [sp+0h] [bp-10h] BYREF
 *(_WORD *)((char *)v11 + 3) = HIBYTE(a3);
 HIWORD(v11[0]) = HIWORD(a4);
 BYTE5(v11[0]) = 69;
 LOWORD(v11[0]) = word_200010F7;
 BYTE2(v11[0]) = byte_200010F6;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 0, a4);
 WORD2(v11[0]) = 28160;
 LOWORD(v11[0]) = word_200010FD;
 BYTE2(v11[0]) = 0;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 1, v4);
 WORD2(v11[0]) = 23040;
 LOWORD(v11[0]) = word_200010F9;
 BYTE2(v11[0]) = 0;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 2, v5);
 WORD2(v11[0]) = 24832;
 LOWORD(v11[0]) = word_200010FB;
 BYTE2(v11[0]) = 0;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 3, v6);
 WORD2(v11[0]) = 30976;
 LOWORD(v11[0]) = word_200010FF;
 BYTE2(v11[0]) = 0;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 4, v7);
 WORD2(v11[0]) = 22528;
 LOWORD(v11[0]) = (unsigned __int8)byte_20001101;
 BYTE2(v11[0]) = 0;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 5, v8);
 WORD2(v11[0]) = 27648;
 LOWORD(v11[0]) = (unsigned __int8)byte_20001102;
 BYTE2(v11[0]) = 0;
 sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 6, v9);
 return v11[0];
}

/* @@ 0x080592D0 sub_80592D0 | 1672B | hexrays | callers(0):  */
void sub_80592D0()
{
 int v0; // r5
 int v1; // r2
 int v2; // r3
 int v3; // r2
 int v4; // r3
 int v5; // r0
 int v6; // r2
 int v7; // r3
 int v8; // r2
 int v9; // r3
 int v10; // r6
 unsigned __int8 *v11; // r7
 char *v12; // r10
 unsigned int v13; // r0
 char v14; // r11
 bool v15; // zf
 unsigned __int8 v16; // r0
 void *v17; // r0
 int v18; // r0
 int v19; // r0
 int v20; // r3
 _DWORD *v21; // r6
 int v22; // r7
 unsigned __int8 v23; // r0
 _DWORD *v24; // r6
 int v25; // r7
 unsigned __int8 v26; // r0
 char v27; // r0
 int v28; // r3
 char v29; // r0
 int v30; // r3
 char v31; // r1
 int v32; // r6
 char v33; // r0
 unsigned __int8 v34; // r0
 char v35; // r0
 int v36; // r3
 char v37; // r0
 char v38; // r0
 char v39; // r0
 char v40; // r0
 int v41; // r6
 unsigned int v42; // r5
 int v43; // r2
 int v44; // r3
 unsigned int v45; // r0
 unsigned int v46; // r0
 char v47; // r0
 int v48; // r3
 char v49; // r0
 unsigned __int8 v50; // [sp+4h] [bp-30h] BYREF
 char v51; // [sp+5h] [bp-2Fh]
 unsigned __int8 v52; // [sp+6h] [bp-2Eh]
 char v53; // [sp+7h] [bp-2Dh]
 unsigned __int8 v54[4]; // [sp+8h] [bp-2Ch] BYREF
 void *v55; // [sp+Ch] [bp-28h] BYREF
 unsigned __int8 v56[4]; // [sp+10h] [bp-24h] BYREF
 _DWORD *v57; // [sp+14h] [bp-20h]
 unsigned __int8 v58; // [sp+18h] [bp-1Ch]
 char v59; // [sp+19h] [bp-1Bh]
 unsigned __int8 v60[4]; // [sp+1Ch] [bp-18h] BYREF
 int v61; // [sp+20h] [bp-14h]
 int v62; // [sp+24h] [bp-10h]
 _DWORD v63[3]; // [sp+28h] [bp-Ch] BYREF
 unsigned __int8 v64[4]; // [sp+34h] [bp+0h] BYREF
 unsigned __int8 v65[69]; // [sp+38h] [bp+4h] BYREF
 unsigned __int8 v66[4]; // [sp+7Dh] [bp+49h] BYREF
 unsigned __int8 v67; // [sp+81h] [bp+4Dh] BYREF
 _BYTE v68[74]; // [sp+82h] [bp+4Eh] BYREF
 v63[0] = *(_DWORD *)sub_8059958;
 v63[1] = loc_805995C;
 v63[2] = loc_8059960;
 v54[0] = 0;
 if ( byte_200010E1 )
 {
  v0 = 1;
  v66[0] = 0;
  v66[1] = 35;
  v66[2] = -56;
  v66[3] = 77;
  sub_803A48C(v66, 38, *(int *)sub_8059958, loc_805995C);
  v67 = -116;
  qmemcpy(v68, "#<%", 3);
  sub_803A48C(&v67, 38, v6, v7);
  v67 = -116;
  qmemcpy(v68, "G<)", 3);
  sub_803A48C(&v67, 38, v8, v9);
  v68[67] = 8;
  v5 = 0;
 }
 else
 {
  v0 = 0;
  v64[0] = 0;
  v64[1] = 88;
  v64[2] = -56;
  v64[3] = 24;
  sub_803A48C(v64, 38, *(int *)sub_8059958, loc_805995C);
  v65[0] = -116;
  v65[1] = 88;
  v65[2] = 60;
  v65[3] = 24;
  sub_803A48C(v65, 38, v1, v2);
  v65[68] = 2;
  v5 = 1;
 }
 v62 = v5;
 v10 = 0;
 v61 = 73 * v0;
 v11 = &v64[73 * v0];
 if ( v11[72] )
 {
  do
  {
   v12 = (char *)&dword_20001044 + v10;
   v13 = *((unsigned __int8 *)&dword_20001044 + v10 + 179);
   if ( v13 < 8 )
   {
    v14 = 9 * v10;
    v15 = *((unsigned __int8 *)&dword_20001044 + 22 * v13 + 274) == 255;
    v16 = v64[v61];
    if ( v15 )
    {
     v50 = v16 + 2;
     v51 = v62 + v11[1] + v14 + 2;
     v52 = v11[2];
     v53 = v11[3];
     if ( *((_BYTE *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 275) == 82 )
      v17 = &unk_804C2B4;
     else
      v17 = &unk_804C2BC;
     v55 = v17;
     sub_803A74A(&v50, (int *)&v55, 0, v4);
     v50 = v64[v61] + 19;
     v51 = v62 + v11[1] + v14 + 3;
     v52 = 120;
     v53 = 7;
     v56[0] = 1;
     v59 = 0;
     v57 = (_DWORD *)((char *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 276);
     sub_802FD28((int)v57, 20);
     sub_802FD88(v56[0], (int)v57, v18, v52, (int)v54);
     v58 = v54[0];
     v54[0] = 20;
    }
    else
    {
     v50 = v16 + 7;
     v51 = v62 + v11[1] + v14 + 3;
     v52 = -124;
     v53 = 7;
     v56[0] = 1;
     v59 = 0;
     v57 = (_DWORD *)((char *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 274);
     sub_802FD28((int)v57, 22);
     sub_802FD88(v56[0], (int)v57, v19, v52, (int)v54);
     v58 = v54[0];
     v54[0] = 22;
    }
    if ( byte_200010F6 < 0 && v10 == v11[72] - 1 )
    {
     if ( v58 )
     {
      if ( v58 >= (unsigned int)v54[0] )
       v58 = v54[0] - 1;
      sub_803A5D4(&v50, v56, 0);
     }
     v60[0] = -123;
     v60[1] = 103;
     v60[2] = 103;
     v60[3] = 7;
     v55 = &unk_804C2C4;
     sub_803A74A(v60, (int *)&v55, 0, v20);
    }
    else
    {
     sub_803A5D4(&v50, v56, 0);
    }
   }
   v10 = (unsigned __int8)(v10 + 1);
  }
  while ( v10 < v11[72] );
 }
 if ( !byte_200010E1 )
  goto LABEL_27;
 v50 = -114;
 v51 = 74;
 v52 = 12;
 v53 = 7;
 v56[0] = 1;
 v59 = 0;
 v21 = v63;
 v22 = 4;
 do
 {
  v57 = v21;
  sub_802FD28((int)v21, 3);
  v58 = v23;
  sub_803A5D4(&v50, v56, 0);
  v51 += 9;
  v21 = (_DWORD *)((char *)v21 + 3);
  --v22;
 }
 while ( v22 );
 v50 = -101;
 v51 = 74;
 v52 = 42;
 v24 = &dword_20001044;
 v25 = 4;
 do
 {
  v57 = (_DWORD *)((char *)v24 + 246);
  sub_802FD28((int)v24 + 246, 7);
  v58 = v26;
  sub_803A5D4(&v50, v56, 0);
  v51 += 9;
  v24 = (_DWORD *)((char *)v24 + 7);
  --v25;
 }
 while ( v25 );
 if ( !byte_200010E1 )
 {
LABEL_27:
  if ( (byte_200010F6 & 0x20) == 0 )
   goto LABEL_49;
 }
 if ( (byte_200010F6 & 0x20) != 0 )
 {
  v50 = -115;
  if ( byte_200010E1 )
   v27 = 92;
  else
   v27 = 89;
  v51 = v27;
  v52 = 58;
  v53 = 111 - v27;
  sub_803A48C(&v50, 22, v3, v4);
  v50 += 2;
  if ( byte_200010E1 )
   v29 = v51 + 1;
  else
   v29 = v51 + 3;
  v51 = v29;
  v52 = 54;
  v53 = 18;
  v55 = &unk_804C3D4;
  sub_803A74A(&v50, (int *)&v55, 0, v28);
  if ( (_BYTE)word_200010FF )
  {
   v50 = -109;
   if ( byte_200010E1 )
    v31 = 105;
   else
    v31 = 104;
   v51 = v31;
   v52 = 37;
   v53 = 3;
   LOBYTE(v32) = 0;
LABEL_41:
   ++v50;
   v55 = &unk_804CA40;
   sub_803A74A(&v50, (int *)&v55, 0, v30);
   while ( 1 )
   {
    v32 = (unsigned __int8)(v32 + 1);
    if ( (unsigned __int8)word_200010FF < v32 )
     break;
    if ( v32 < 36 )
     goto LABEL_41;
   }
  }
  v50 = -72;
  if ( byte_200010E1 )
   v33 = 103;
  else
   v33 = 102;
  v51 = v33;
  v52 = 10;
  v53 = 5;
  v56[0] = 0;
  v59 = 2;
  v57 = (_DWORD *)((char *)&word_200010FF + 1);
  sub_802FD28((int)&word_200010FF + 1, 2);
  v58 = v34;
  sub_803A5D4(&v50, v56, 0);
 }
 if ( byte_200010E1 || (byte_200010F6 & 0x20) == 0 )
 {
LABEL_49:
  v50 = -114;
  if ( byte_200010E1 )
   v35 = 37;
  else
   v35 = 90;
  v51 = v35;
  v52 = 5;
  v53 = 29;
  v55 = &unk_804C310;
  sub_803A74A(&v50, (int *)&v55, 0, v4);
  if ( byte_20001102 < 0 )
  {
   v50 = -114;
   if ( byte_200010E1 )
    v37 = 37;
   else
    v37 = 90;
   v51 = v37;
   v52 = 3;
   v53 = 5;
   v55 = &unk_804C320;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( byte_200010E1 )
   v38 = 37;
  else
   v38 = 90;
  v51 = v38;
  v52 = 2;
  v53 = 5;
  v55 = &unk_804C318;
  if ( (byte_20001102 & 0x40) != 0 )
  {
   v50 = -110;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( (byte_20001102 & 0x20) != 0 )
  {
   v50 = -107;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( (byte_20001102 & 0x10) != 0 )
  {
   v50 = -104;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( byte_200010E1 )
   v39 = 37;
  else
   v39 = 90;
  v51 = v39;
  v52 = 2;
  v53 = 5;
  v55 = &unk_804C318;
  if ( (byte_20001102 & 8) != 0 )
  {
   v50 = -97;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( (byte_20001102 & 4) != 0 )
  {
   v50 = -94;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( (byte_20001102 & 2) != 0 )
  {
   v50 = -91;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( (byte_20001102 & 1) != 0 )
  {
   v50 = -88;
   if ( byte_200010E1 )
    v40 = 37;
   else
    v40 = 90;
   v51 = v40;
   v52 = 3;
   v53 = 5;
   v55 = &unk_804C328;
   sub_803A74A(&v50, (int *)&v55, 0, v36);
  }
  if ( v0 )
   v41 = 27;
  else
   v41 = 14;
  if ( v0 )
   v42 = 43;
  else
   v42 = 96;
  sub_803E606(144, v42, v41);
  if ( byte_20001138 )
  {
   if ( (unsigned __int8)byte_20001138 >= 0x36u )
    v45 = 197;
   else
    v45 = (unsigned __int8)(byte_20001138 - 112);
   sub_802F0FA(v45, v42, v41);
  }
  if ( byte_20001139 )
  {
   if ( (unsigned __int8)byte_20001139 >= 0x36u )
    v46 = 197;
   else
    v46 = (unsigned __int8)(byte_20001139 - 112);
   sub_802F0FA(v46, v42, v41);
  }
  if ( (byte_200010F6 & 0x40) != 0 )
  {
   v50 = -74;
   if ( byte_200010E1 )
    v47 = 36;
   else
    v47 = 89;
   v51 = v47;
   v52 = 16;
   v53 = 9;
   sub_803A48C(&v50, 22, v43, v44);
   v50 = -73;
   if ( byte_200010E1 )
    v49 = 37;
   else
    v49 = 90;
   v51 = v49;
   v52 = 15;
   v53 = 7;
   v55 = &unk_804C2DC;
   sub_803A74A(&v50, (int *)&v55, 0, v48);
  }
 }
 sub_803C10E();
}

/* @@ 0x08059958 sub_8059958 | 12B | hexrays | callers(0):  */
int __fastcall sub_8059958(int a1, int a2)
{
 int v2; // r7
 return sub_8059964(a1, a2, v2);
}

/* @@ 0x08059964 sub_8059964 | 658B | hexrays | callers(0):  */
unsigned __int8 *sub_8059964()
{
 char v0; // r0
 int v1; // r0
 int v2; // r2
 int v3; // r3
 _DWORD *v4; // r5
 unsigned __int8 v5; // r11
 int v6; // r7
 int v7; // r0
 int v8; // r5
 _DWORD *v9; // r11
 unsigned __int8 v10; // r7
 bool v11; // zf
 int v12; // r4
 int v13; // r10
 char v14; // r0
 int v15; // r3
 unsigned __int8 *result; // r0
 unsigned __int8 v17; // r0
 char v18; // r0
 unsigned __int8 v19; // [sp+8h] [bp-40h] BYREF
 char v20[7]; // [sp+9h] [bp-3Fh] BYREF
 unsigned __int8 v21[4]; // [sp+10h] [bp-38h] BYREF
 void *v22; // [sp+14h] [bp-34h]
 char v23; // [sp+18h] [bp-30h]
 char v24; // [sp+19h] [bp-2Fh]
 char v25; // [sp+1Ah] [bp-2Eh]
 int v26[11]; // [sp+1Ch] [bp-2Ch] BYREF
 v20[3] = 0;
 v19 = 0;
 v20[0] = 88;
 *(_WORD *)&v20[1] = 2248;
 v21[0] = 2;
 v24 = 0;
 v25 = 0;
 sub_802FD28((int)&unk_200010E2, 20);
 v23 = v0;
 v22 = &unk_200010E2;
 sub_803A8E2(&v19, v21, 1);
 v19 = -80;
 v20[0] = 89;
 *(_WORD *)&v20[1] = 2584;
 v21[0] = 2;
 v24 = 2;
 v23 = 4;
 v22 = &unk_200011EF;
 sub_803A5D4(&v19, v21, 0);
 if ( byte_20001156 )
 {
  v19 = 0;
  v20[0] = 101;
  *(_WORD *)&v20[1] = 2760;
  v21[0] = 2;
  v24 = 0;
  v22 = &unk_200011A3;
  sub_802FD28((int)&unk_200011A3, 73);
  sub_802FD88(v21[0], (int)v22, v1, (unsigned __int8)v20[1], (int)&v20[3]);
  v23 = v20[3];
  sub_803A5D4(&v19, v21, 0);
 }
 else
 {
  qmemcpy(v20, "e&\n", 3);
  v21[0] = 2;
  v24 = 1;
  v4 = &dword_20001044;
  v5 = 1;
  v6 = 4;
  do
  {
   v19 = v5;
   v22 = (char *)v4 + 275;
   sub_802FD28((int)v4 + 275, 19);
   sub_802FD88(v21[0], (int)v22, v7, (unsigned __int8)v20[1], (int)&v20[3]);
   v23 = v20[3];
   sub_803A5D4(&v19, v21, 0);
   v5 += 40;
   v4 = (_DWORD *)((char *)v4 + 19);
   --v6;
  }
  while ( v6 );
 }
 v21[0] = 2;
 v24 = 1;
 v25 = 0;
 v8 = 0;
 v9 = &dword_20001044;
 v10 = 1;
 do
 {
  v11 = v8 + 51 == (unsigned __int8)byte_200010DB;
  if ( v8 + 51 != (unsigned __int8)byte_200010DB )
   v11 = v8 + 1 == (unsigned __int8)byte_200011EE;
  if ( v11 )
   v12 = 41;
  else
   v12 = 42;
  v13 = v8 + 1;
  v19 = v10;
  if ( v8 + 1 == (unsigned __int8)byte_200011EC )
  {
   v20[0] = 113;
   *(_WORD *)&v20[1] = 3878;
   sub_803A48C(&v19, v12, v2, v3);
   v19 = v10 + 9;
   v20[0] = 116;
   *(_WORD *)&v20[1] = 14;
   sub_802FD28((int)v9 + 126, 5);
   v23 = v14;
   v22 = (char *)v9 + 126;
   sub_803A5D4(&v19, v21, 1);
   v19 = v10 + 28;
   strcpy(v20, "t");
   v20[2] = 0;
   v26[0] = (int)&unk_804C25C;
   sub_803A74A(&v19, v26, 1, v15);
   result = (unsigned __int8 *)(unsigned __int8)byte_200011ED;
   if ( v13 != (unsigned __int8)byte_200011ED )
    goto LABEL_17;
   v17 = v10 + 7;
  }
  else
  {
   v20[0] = 113;
   *(_WORD *)&v20[1] = 3878;
   sub_802FD28((int)v9 + 126, 5);
   v23 = v18;
   v22 = (char *)v9 + 126;
   sub_803AA9A(&v19, v12, v21, 0, 0, 0);
   result = (unsigned __int8 *)(unsigned __int8)byte_200011ED;
   if ( v13 != (unsigned __int8)byte_200011ED )
    goto LABEL_17;
   v17 = v19 + 10;
  }
  v19 = v17;
  strcpy(v20, "t");
  v20[2] = 0;
  v26[0] = (int)&unk_804C264;
  result = sub_803A74A(&v19, v26, 1, v3);
LABEL_17:
  ++v8;
  v10 += 40;
  v9 = (_DWORD *)((char *)v9 + 5);
 }
 while ( v8 < 5 );
 return result;
}

/* @@ 0x08059BFC sub_8059BFC | 474B | hexrays | callers(0):  */
void sub_8059BFC()
{
 char v0; // r0
 char v1; // r0
 int v2; // r3
 char v3; // r0
 int v4; // [sp+8h] [bp-28h] BYREF
 char v5[4]; // [sp+Ch] [bp-24h] BYREF
 char v6[4]; // [sp+10h] [bp-20h] BYREF
 __int16 *v7; // [sp+14h] [bp-1Ch]
 char v8; // [sp+18h] [bp-18h]
 char v9; // [sp+19h] [bp-17h]
 char v10; // [sp+1Ah] [bp-16h]
 void *v11; // [sp+1Ch] [bp-14h] BYREF
 *(_WORD *)v5 = 0;
 v4 = 147347456;
 v6[0] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v8 = v0;
 v7 = (__int16 *)&unk_200010E2;
 v9 = 0;
 v10 = 0;
 if ( &unk_200010E2 )
  sub_803A8E2((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 1);
 LOWORD(v4) = 25856;
 BYTE2(v4) = 25;
 v6[0] = 2;
 v9 = 2;
 sub_802FD28((int)&word_200010F7, 2);
 v8 = v1;
 v7 = &word_200010F7;
 sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
 LOWORD(v4) = 25881;
 BYTE2(v4) = 12;
 v6[0] = 2;
 v9 = 0;
 v8 = 2;
 v7 = &word_200010F9;
 sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
 if ( byte_200010F6 < 0 )
 {
  v4 = 26115;
  v11 = &unk_804C3E4;
  sub_803A74A((unsigned __int8 *)&v4, (int *)&v11, 0, v2);
 }
 if ( (unsigned int)(unsigned __int8)word_200010FB - 1 <= 1 )
  sub_803C078(1u, 0x67u, (int)&unk_804D2C8 + 8 * (unsigned __int8)word_200010FB - 8, 0);
 qmemcpy(&v4, "7Z8", 3);
 v6[0] = 2;
 v9 = 2;
 sub_802FD28((int)&word_200010FB + 1, 10);
 v8 = v3;
 v7 = (__int16 *)((char *)&word_200010FB + 1);
 sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
 qmemcpy(&v4, "vZZ", 3);
 v6[0] = 2;
 v9 = 0;
 v8 = 6;
 v7 = (__int16 *)&byte_20001106;
 sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
 sub_80404A6(0, v6, 0);
 LOWORD(v4) = 25655;
 BYTE2(v4) = -112;
 v9 = 0;
 v8 = 16;
 v7 = (__int16 *)&unk_2000110C;
 sub_803E4F4(8, 0, (unsigned __int8 *)v6, 0x90u, &v5[1], v5);
 sub_803A65E((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0, (unsigned __int8)v5[1], v5[0]);
 sub_803C10E();
}

/* @@ 0x08059DDC sub_8059DDC | 668B | hexrays | callers(0):  */
unsigned __int8 *sub_8059DDC()
{
 char v0; // r0
 char v1; // r0
 int v2; // r3
 int v3; // r6
 _DWORD *v4; // r7
 unsigned __int8 v5; // r4
 __int16 v6; // r3
 int v7; // r2
 int v8; // r3
 int v9; // r3
 int v10; // r3
 int v11; // r5
 char *v12; // r6
 unsigned __int8 v13; // r7
 int v14; // r4
 char v15; // r0
 unsigned __int8 *result; // r0
 unsigned __int8 v17; // [sp+Ch] [bp-34h] BYREF
 char v18; // [sp+Dh] [bp-33h]
 __int16 v19; // [sp+Eh] [bp-32h]
 void *v20; // [sp+10h] [bp-30h] BYREF
 unsigned __int8 v21[4]; // [sp+14h] [bp-2Ch] BYREF
 char *v22; // [sp+18h] [bp-28h]
 char v23; // [sp+1Ch] [bp-24h]
 char v24; // [sp+1Dh] [bp-23h]
 char v25; // [sp+1Eh] [bp-22h]
 v17 = 0;
 v18 = 88;
 v19 = 2248;
 v21[0] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v23 = v0;
 v22 = (char *)&unk_200010E2;
 v24 = 0;
 v25 = 0;
 sub_803A8E2(&v17, v21, 1);
 v17 = -84;
 v18 = 101;
 LOBYTE(v19) = 20;
 v21[0] = 2;
 v24 = 2;
 sub_802FD28((int)&word_200010F9 + 1, 4);
 v23 = v1;
 v22 = (char *)&word_200010F9 + 1;
 sub_803A5D4(&v17, v21, 0);
 if ( HIBYTE(word_200010F7) )
 {
  v17 = 34;
  v18 = 106;
  v19 = 0;
  v20 = &unk_804C204;
  sub_803A74A(&v17, (int *)&v20, 0, v2);
 }
 if ( (_BYTE)word_200010F9 )
 {
  v17 = -93;
  v18 = 106;
  v19 = 0;
  v20 = &unk_804C20C;
  sub_803A74A(&v17, (int *)&v20, 0, v2);
 }
 v17 = 39;
 v18 = 106;
 v19 = 0;
 v20 = &unk_804C1F4;
 sub_803A74A(&v17, (int *)&v20, 0, v2);
 LOBYTE(v19) = 2;
 v3 = 0;
 v4 = &dword_20001044;
 v5 = 39;
 do
 {
  v17 = v5;
  v6 = *((unsigned __int8 *)v4 + 186);
  v18 = 106 - v6;
  HIBYTE(v19) = v6;
  sub_802FBE8(v5, (unsigned __int8)(106 - v6), (unsigned __int8)v19, v6, 0);
  if ( v3 + 1 == (unsigned __int8)word_200010F7 )
  {
   v17 = v5 - 2;
   v18 = 107;
   v19 = 774;
   v20 = &unk_804C21C;
   sub_803005E((unsigned __int8)(v5 - 2), 0x6Bu, 6, 3);
   sub_803A74A(&v17, (int *)&v20, 0, v9);
   v17 = v5;
   v18 = 106;
   v19 = 258;
   sub_802FBE8(v5, 0x6Au, 2, 1, 1);
  }
  ++v3;
  v5 += 2;
  v4 = (_DWORD *)((char *)v4 + 1);
 }
 while ( v3 < 61 );
 v19 = 3878;
 v21[0] = 2;
 v24 = 1;
 v25 = 0;
 if ( byte_200010DB == 51 )
 {
  v17 = 1;
  v18 = 113;
  v19 = 3878;
  sub_803A48C(&v17, 41, v7, v8);
  v17 = 11;
  v18 = 116;
  if ( byte_200010F6 )
   v20 = &unk_804C170;
  else
   v20 = &unk_804C168;
  sub_803A74A(&v17, (int *)&v20, 1, v10);
 }
 else if ( byte_200010F6 )
 {
  sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C170, 10, 3);
 }
 else
 {
  sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C168, 10, 3);
 }
 v11 = 1;
 v12 = (char *)&unk_20001049;
 v13 = 41;
 do
 {
  if ( v11 + 51 == (unsigned __int8)byte_200010DB )
   v14 = 41;
  else
   v14 = 42;
  v17 = v13;
  v18 = 113;
  v19 = 3878;
  sub_802FD28((int)(v12 + 126), 5);
  v23 = v15;
  v22 = v12 + 126;
  result = sub_803AA9A(&v17, v14, v21, 0, 0, 0);
  ++v11;
  v13 += 40;
  v12 += 5;
 }
 while ( v11 < 5 );
 return result;
}

/* @@ 0x0805A084 sub_805A084 | 612B | hexrays | callers(1): sub_80583D8 */
void sub_805A084()
{
 int v0; // r5
 char v1; // r0
 char v2; // r0
 char v3; // r0
 char v4; // r0
 char v5; // r0
 char v6; // r0
 char v7; // r0
 char v8; // r0
 char v9; // r0
 char v10; // r0
 char v11; // r0
 char v12; // r0
 char v13; // r0
 char v14; // r0
 char v15; // r0
 char v16; // r0
 char v17; // r0
 char v18; // r0
 unsigned __int8 v19; // [sp+0h] [bp-20h] BYREF
 char v20; // [sp+1h] [bp-1Fh]
 char v21; // [sp+2h] [bp-1Eh]
 char v22; // [sp+3h] [bp-1Dh]
 unsigned __int8 v23[4]; // [sp+4h] [bp-1Ch] BYREF
 char *v24; // [sp+8h] [bp-18h]
 char v25; // [sp+Ch] [bp-14h]
 char v26; // [sp+Dh] [bp-13h]
 char v27; // [sp+Eh] [bp-12h]
 v0 = (unsigned __int8)byte_200010E1;
 v19 = 0;
 if ( byte_200010E1 == 1 )
  v1 = 56;
 else
  v1 = 35;
 v20 = v1;
 v21 = -56;
 v22 = 8;
 v23[0] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v25 = v2;
 v24 = (char *)&unk_200010E2;
 v26 = 0;
 v27 = 0;
 if ( &dword_20001044 != (_DWORD *)-158 )
  sub_803A8E2(&v19, v23, 1);
 v19 = 7;
 if ( v0 == 1 )
  v3 = 69;
 else
  v3 = 51;
 v20 = v3;
 v21 = 18;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&byte_20001156, 4);
 v25 = v4;
 v24 = &byte_20001156;
 sub_803A5D4(&v19, v23, 0);
 v19 = 37;
 if ( v0 == 1 )
  v5 = 69;
 else
  v5 = 51;
 v20 = v5;
 v21 = -94;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&byte_2000115A, 70);
 v25 = v6;
 v24 = &byte_2000115A;
 sub_803A5D4(&v19, v23, 0);
 v19 = 7;
 if ( v0 == 1 )
  v7 = 80;
 else
  v7 = 67;
 v20 = v7;
 v21 = 18;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&unk_200011A0, 4);
 v25 = v8;
 v24 = (char *)&unk_200011A0;
 sub_803A5D4(&v19, v23, 0);
 v19 = 37;
 if ( v0 == 1 )
  v9 = 80;
 else
  v9 = 67;
 v20 = v9;
 v21 = -94;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&unk_200011A4, 70);
 v25 = v10;
 v24 = (char *)&unk_200011A4;
 sub_803A5D4(&v19, v23, 0);
 v19 = 7;
 if ( v0 == 1 )
  v11 = 91;
 else
  v11 = 83;
 v20 = v11;
 v21 = 18;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&unk_200011EA, 4);
 v25 = v12;
 v24 = (char *)&unk_200011EA;
 sub_803A5D4(&v19, v23, 0);
 v19 = 37;
 if ( v0 == 1 )
  v13 = 91;
 else
  v13 = 83;
 v20 = v13;
 v21 = -94;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&byte_200011EE, 70);
 v25 = v14;
 v24 = &byte_200011EE;
 sub_803A5D4(&v19, v23, 0);
 v19 = 7;
 if ( v0 == 1 )
  v15 = 102;
 else
  v15 = 99;
 v20 = v15;
 v21 = 18;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&unk_20001234, 4);
 v25 = v16;
 v24 = (char *)&unk_20001234;
 sub_803A5D4(&v19, v23, 0);
 v19 = 37;
 if ( v0 == 1 )
  v17 = 102;
 else
  v17 = 99;
 v20 = v17;
 v21 = -94;
 v23[0] = 1;
 v26 = 0;
 sub_802FD28((int)&unk_20001238, 70);
 v25 = v18;
 v24 = (char *)&unk_20001238;
 sub_803A5D4(&v19, v23, 0);
 sub_803C10E();
}

/* @@ 0x0805A2E8 sub_805A2E8 | 124B | ghidra | callers(0):  */
void sub_805A2E8(void)
{
 uint uVar1;
 byte local_20 [8];
 undefined *local_18;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 local_20[0] = 0;
 local_20[1] = 0x58;
 local_20[2] = 200;
 local_20[3] = 8;
 local_20[4] = 2;
 uVar1 = sub_802FD28(0x200010e2,0x14);
 local_14 = (undefined1)uVar1;
 local_18 = &DAT_200010e2;
 local_13 = 0;
 local_12 = 0;
 sub_803A8E2(local_20,local_20 + 4,1,(undefined1 *)0x0);
 local_20[0] = 0;
 local_20[1] = 0x65;
 local_20[2] = 200;
 local_13 = 0;
 local_20[4] = 2;
 local_14 = 0x18;
 local_18 = &DAT_200010f6;
 sub_803A5D4(local_20,local_20 + 4,'\0');
 sub_803C10E();
 return;
}

/* @@ 0x0805A370 sub_805A370 | 572B | hexrays | callers(0):  */
unsigned int sub_805A370()
{
 char v0; // r0
 _DWORD *v1; // r5
 unsigned __int8 v2; // r6
 int v3; // r7
 int v4; // r0
 int v5; // r5
 _DWORD *v6; // r6
 unsigned __int8 v7; // r7
 bool v8; // zf
 int v9; // r4
 char v10; // r0
 int v11; // r2
 int v12; // r3
 unsigned int result; // r0
 int v14; // r3
 int v15; // r3
 int v16; // r5
 bool v17; // cc
 char v18; // r0
 unsigned __int8 v19; // [sp+8h] [bp-30h] BYREF
 char v20; // [sp+9h] [bp-2Fh]
 __int16 v21; // [sp+Ah] [bp-2Eh]
 char v22[4]; // [sp+Ch] [bp-2Ch] BYREF
 void *v23; // [sp+10h] [bp-28h]
 char v24; // [sp+14h] [bp-24h] BYREF
 char v25; // [sp+15h] [bp-23h]
 char v26; // [sp+16h] [bp-22h]
 int v27[8]; // [sp+18h] [bp-20h] BYREF
 v19 = 0;
 v20 = 88;
 v21 = 2248;
 v22[0] = 2;
 sub_802FD28((int)&unk_200010E2, 20);
 v24 = v0;
 v23 = &unk_200010E2;
 v25 = 0;
 v26 = 0;
 sub_803A8E2(&v19, (unsigned __int8 *)v22, 1);
 v20 = 100;
 v21 = 3108;
 v25 = 1;
 sub_80404A6(0, v22, 0);
 v1 = &dword_20001044;
 v2 = 2;
 v3 = 4;
 do
 {
  v19 = v2;
  v23 = (char *)v1 + 178;
  sub_802FD28((int)v1 + 178, 16);
  sub_802FD88((unsigned __int8)v22[0], (int)v23, v4, (unsigned __int8)v21, (int)&v24);
  sub_803A5D4(&v19, (unsigned __int8 *)v22, 0);
  v2 += 40;
  v1 += 4;
  --v3;
 }
 while ( v3 );
 v22[0] = 2;
 v25 = 1;
 v26 = 0;
 v5 = 0;
 v6 = &dword_20001044;
 v7 = 1;
 do
 {
  v8 = v5 + 51 == (unsigned __int8)byte_200010DB;
  if ( v5 + 51 != (unsigned __int8)byte_200010DB )
   v8 = v5 + 1 == (unsigned __int8)byte_20001137;
  if ( v8 )
   v9 = 41;
  else
   v9 = 42;
  v19 = v7;
  v20 = 113;
  v21 = 3878;
  sub_802FD28((int)v6 + 126, 5);
  v24 = v10;
  v23 = (char *)v6 + 126;
  sub_803AA9A(&v19, v9, (unsigned __int8 *)v22, 0, 0, 0);
  if ( v5 + 1 == (unsigned __int8)byte_20001136 )
  {
   v19 += 10;
   v20 = 116;
   v21 = 0;
   v27[0] = (int)&unk_804C264;
   sub_803A74A(&v19, v27, 1, v12);
  }
  ++v5;
  v7 += 40;
  v6 = (_DWORD *)((char *)v6 + 5);
 }
 while ( v5 < 5 );
 result = (unsigned __int8)byte_20001138;
 if ( byte_20001138 == 1 )
 {
  v19 = 121;
  v20 = 89;
  v21 = 6223;
  sub_803A48C(&v19, 22, v11, v12);
  v19 += 8;
  v20 += 4;
  v21 = 4419;
  v27[0] = (int)&unk_804D260;
  sub_803A74A(&v19, v27, 0, v14);
  v16 = (unsigned __int8)byte_20001139;
  if ( byte_20001139 )
  {
   v19 = -123;
   v20 = 105;
   v21 = 513;
   v17 = (unsigned __int8)byte_20001139 < 0x24u;
   if ( (unsigned __int8)byte_20001139 < 0x24u )
    v17 = byte_20001139 == 0;
   else
    v16 = 35;
   if ( !v17 )
   {
    do
    {
     ++v19;
     v27[0] = (int)&unk_804CA40;
     sub_803A74A(&v19, v27, 0, v15);
     --v16;
    }
    while ( v16 );
   }
  }
  v19 = -86;
  v20 = 103;
  v21 = 1294;
  v22[0] = 0;
  v25 = 2;
  v23 = &unk_2000113A;
  sub_802FD28((int)&unk_2000113A, 3);
  v24 = v18;
  return sub_803A5D4(&v19, (unsigned __int8 *)v22, 0);
 }
 return result;
}

/* @@ 0x0805C4E0 sub_805C4E0 | 322B | hexrays | callers(1): sub_804054E */
unsigned __int8 *sub_805C4E0()
{
 int v0; // r5
 unsigned int v1; // r3
 int v2; // r0
 bool v3; // zf
 unsigned int v4; // r5
 __int16 v5; // r6
 bool v6; // zf
 bool v7; // zf
 bool v8; // zf
 bool v9; // zf
 unsigned __int8 *result; // r0
 char v11; // r3
 unsigned int v12; // r1
 unsigned __int8 v13[28]; // [sp+4h] [bp-1Ch] BYREF
 v0 = sub_802EFF2(0, 0x88u, (unsigned __int8)byte_20001293);
 v13[0] = 6;
 v13[1] = 3;
 v13[2] = -66;
 v13[3] = 122;
 sub_803AC5C(v13, 2u, 1, v1);
 sub_803C038();
 sub_80403BE((unsigned __int8)byte_20001295, (unsigned __int8)byte_20001294);
 v2 = byte_8062CA5[16 * v0];
 v3 = v2 == 0;
 if ( byte_8062CA5[16 * v0] )
  v3 = v2 == 1;
 if ( v3 || v2 == 2 )
 {
  v4 = 11;
  v5 = 144;
 }
 else
 {
  v4 = 16;
  v5 = 139;
 }
 v6 = byte_2000135F == 101;
 if ( byte_2000135F != 101 )
  v6 = byte_2000135E == 1;
 if ( v6 )
  sub_802FBE8(v4, 8u, v5, 27, 1);
 v7 = byte_2000135F == 102;
 if ( byte_2000135F != 102 )
  v7 = byte_2000135E == 2;
 if ( v7 )
  sub_802FBE8(v4, 0x24u, v5, 27, 1);
 v8 = byte_2000135F == 103;
 if ( byte_2000135F != 103 )
  v8 = byte_2000135E == 3;
 if ( v8 )
  sub_802FBE8(v4, 0x40u, v5, 27, 1);
 v9 = byte_2000135F == 104;
 if ( byte_2000135F != 104 )
  v9 = byte_2000135E == 4;
 if ( v9 )
  sub_802FBE8(v4, 0x5Cu, v5, 27, 1);
 result = (unsigned __int8 *)(unsigned __int8)byte_2000135F;
 switch ( byte_2000135F )
 {
  case 'i':
   sub_802FBE8(0xA4u, 9u, 25, 35, 1);
   v11 = 39;
   v12 = 7;
   break;
  case 'j':
   sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
   v11 = 39;
   v12 = 51;
   break;
  case 'k':
   sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
   v11 = 23;
   v12 = 97;
   break;
  default:
   return result;
 }
 return sub_802F002(0xA2u, v12, 29, v11);
}

