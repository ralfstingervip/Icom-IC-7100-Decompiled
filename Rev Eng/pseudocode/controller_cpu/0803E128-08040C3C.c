/* @@ 0x0803E128 sub_803E128 | 406B | hexrays | callers(2): sub_803B494, sub_8058FD8 */
unsigned int sub_803E128()
{
 char v0; // r6
 char v1; // r7
 int v2; // r3
 int v3; // r2
 int v4; // r3
 char v5; // r1
 int v6; // r4
 char v7; // r0
 int v8; // r0
 int v10; // [sp+4h] [bp-24h] BYREF
 int v11[8]; // [sp+8h] [bp-20h] BYREF
 v0 = 3;
 v1 = 0;
 sub_803C078(0x29u, 0x5Au, (int)&unk_804C0E8, 0);
 if ( byte_200010F8 )
 {
  v10 = 31283;
  v11[0] = (int)&unk_804C100;
  sub_803A74A((unsigned __int8 *)&v10, v11, 0, v2);
 }
 if ( byte_200010F9 )
 {
  v10 = 31383;
  v11[0] = (int)&unk_804C108;
  sub_803A74A((unsigned __int8 *)&v10, v11, 0, v2);
 }
 sub_803C078(0x95u, 0x5Au, (int)&unk_804C0F0, 0);
 v10 = 0;
 switch ( byte_200010FA )
 {
  case 3:
   v1 = 59;
   v5 = 27;
LABEL_19:
   BYTE2(v10) = v5;
   break;
  case 5:
   v1 = 59;
   v5 = 15;
   goto LABEL_19;
  case 7:
   v1 = 62;
   v5 = 9;
   goto LABEL_19;
  case 9:
   v1 = 59;
   v5 = 7;
   goto LABEL_19;
  case 11:
   v1 = 60;
LABEL_18:
   v5 = 5;
   goto LABEL_19;
  case 13:
   v0 = 2;
   v1 = 58;
   goto LABEL_18;
 }
 v6 = 0;
 if ( byte_200010FA )
 {
  while ( 1 )
  {
   LOBYTE(v10) = v1 + v6 * (v0 + BYTE2(v10));
   v7 = *((_BYTE *)&dword_20001044 + v6 + 187);
   BYTE1(v10) = 120 - v7;
   HIBYTE(v10) = v7;
   sub_803A48C((unsigned __int8 *)&v10, 21, v3, v4);
   v8 = (unsigned __int8)byte_200010F7 - 1;
   if ( v6 != (unsigned __int8)byte_200010FA >> 1 )
    break;
   if ( v6 == v8 )
    goto LABEL_25;
   sub_802F0FA((unsigned __int8)(v10 + (BYTE2(v10) >> 1)), (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + 2), 3);
LABEL_27:
   v6 = (unsigned __int8)(v6 + 1);
   if ( v6 >= (unsigned __int8)byte_200010FA )
    return sub_802EEEC(0x39u, 0x6Eu, 91, 1u, 1);
  }
  if ( v6 != v8 )
  {
   sub_802EEAC((unsigned __int8)(v10 + (BYTE2(v10) >> 1)), (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + v0), 1);
   goto LABEL_27;
  }
LABEL_25:
  sub_8004596(
   (int)&unk_804C118,
   (unsigned __int8)(v10 + (BYTE2(v10) >> 1) - 2),
   (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + 2),
   0);
  goto LABEL_27;
 }
 return sub_802EEEC(0x39u, 0x6Eu, 91, 1u, 1);
}

/* @@ 0x0803E2BE sub_803E2BE | 162B | ghidra | callers(3): sub_803DB9E, sub_803DDD0, sub_803DEE4 */
void sub_803E2BE(byte *param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 if (param_2 == 0) {
  sub_802EEAC((uint)*param_1,(uint)param_1[1],(uint)param_1[2]);
  sub_802F0FA((uint)*param_1,(uint)param_1[1],(uint)param_1[3]);
  uVar3 = (uint)(byte)(param_1[2] - 6);
  uVar2 = (uint)(byte)((param_1[3] + param_1[1]) - 1);
  uVar1 = (uint)(byte)(*param_1 + 6);
 }
 else if (param_2 == 1 || param_2 == 2) {
  sub_802EEAC((uint)(byte)(*param_1 + 6),(uint)param_1[1],(uint)(byte)(param_1[2] - 6));
  sub_802F0FA((uint)*param_1,(uint)param_1[1],(uint)param_1[3]);
  uVar3 = (uint)(byte)(param_1[2] - 6);
  uVar2 = (uint)(byte)((param_1[3] + param_1[1]) - 1);
  uVar1 = (uint)(byte)(*param_1 + 6);
 }
 else {
  if (param_2 != 3) {
   return;
  }
  sub_802EEAC((uint)(byte)(*param_1 + 6),(uint)param_1[1],(uint)(byte)(param_1[2] - 6));
  sub_802F0FA((uint)*param_1,(uint)param_1[1],(uint)param_1[3]);
  uVar3 = (uint)param_1[2];
  uVar2 = (uint)(byte)((param_1[3] + param_1[1]) - 1);
  uVar1 = (uint)*param_1;
 }
 sub_802EEAC(uVar1,uVar2,uVar3);
 sub_802F0FA((uint)(byte)((param_1[2] + *param_1) - 1),(uint)param_1[1],(uint)param_1[3]);
 return;
}

/* @@ 0x0803E360 sub_803E360 | 212B | hexrays | callers(1): sub_80401BC */
unsigned int __fastcall sub_803E360(unsigned int result, int a2, int a3)
{
 unsigned __int8 *v3; // r4
 unsigned __int8 v4; // r0
 unsigned __int8 v5; // r0
 unsigned __int8 v6; // [sp+4h] [bp-1Ch] BYREF
 char v7; // [sp+5h] [bp-1Bh]
 char v8; // [sp+6h] [bp-1Ah]
 char v9; // [sp+7h] [bp-19h]
 unsigned __int8 v10[4]; // [sp+8h] [bp-18h] BYREF
 unsigned __int8 *v11; // [sp+Ch] [bp-14h]
 unsigned __int8 v12; // [sp+10h] [bp-10h]
 char v13; // [sp+11h] [bp-Fh]
 char v14; // [sp+12h] [bp-Eh]
 v3 = (unsigned __int8 *)result;
 if ( result )
 {
  if ( a2 == 7 )
  {
   if ( a3 == 1 )
    v4 = 6;
   else
    v4 = 7;
   v10[0] = v4;
  }
  else
  {
   v10[0] = a2;
  }
  v13 = 0;
  v14 = 0;
  v12 = (unsigned __int8)sub_803071C(v3);
  v11 = v3;
  v6 = 11;
  v7 = 1;
  v8 = sub_802FD88(v10[0], (int)v3, v12, 0, 0);
  v9 = 0;
  sub_803A5D4(&v6, v10, 1);
  if ( v10[0] == 6 )
   v5 = sub_8030528((int)&unk_2000104F, 20);
  else
   sub_802FD28((int)&unk_2000104F, 20);
  v12 = v5;
  v11 = (unsigned __int8 *)&unk_2000104F;
  v6 += v8;
  v7 = 1;
  v8 = sub_802FD88(v10[0], (int)&unk_2000104F, v5, 0, 0);
  v9 = 0;
  return sub_803A5D4(&v6, v10, 1);
 }
 return result;
}

/* @@ 0x0803E438 sub_803E438 | 166B | hexrays | callers(1): sub_804054E */
int sub_803E438()
{
 char *v0; // r4
 bool v1; // zf
 int v2; // r5
 _BYTE *v3; // r6
 int result; // r0
 sub_8045006((byte_2000104D & 0x10) == 0);
 v0 = &byte_20001E64;
 byte_20001E64 = byte_20001063;
 byte_20001E65 = byte_20001064;
 byte_20001E66 = byte_20001065;
 byte_20001E67 = byte_20001066;
 byte_20001E68 = byte_20001067;
 byte_20001E69 = byte_20001068;
 byte_20001E6A = byte_20001069;
 byte_20001E6B = byte_2000106A;
 v1 = byte_2000104E == 1;
 if ( byte_2000104E != 1 )
  v1 = byte_2000104E == 2;
 if ( v1 )
 {
  byte_20001E6C = byte_200010DD;
  byte_20001E6D = byte_200010DE;
  byte_20001E6E = byte_200010DF;
  byte_20001E6F = byte_200010E0;
 }
 byte_20001E70 = byte_2000128F;
 byte_20001E71 = byte_20001290;
 byte_20001E72 = byte_20001291;
 byte_20001E73 = byte_20001292;
 byte_20001E74 = byte_200013C8;
 byte_20001E75 = byte_200013C9;
 byte_20001E76 = byte_200013CA;
 byte_20001E77 = byte_200013CB;
 v2 = 0;
 v3 = &unk_20001E78;
 do
 {
  result = (unsigned __int8)*v0;
  if ( !*v0 )
  {
   *v3 = result;
   result = sub_804502A((unsigned __int8)v2);
  }
  ++v2;
  ++v3;
  ++v0;
 }
 while ( v2 < 20 );
 return result;
}

/* @@ 0x0803E4F4 sub_803E4F4 | 130B | hexrays | callers(51): sub_8036142, sub_803C704, sub_803CA42, sub_803CECC, sub_803D0CC */
void __fastcall sub_803E4F4(int a1, int a2, unsigned __int8 *a3, unsigned __int8 a4, _BYTE *a5, char *a6)
{
 int v8; // r7
 int v9; // r2
 unsigned __int8 v10; // r5
 unsigned int v11; // r0
 v8 = a2 + a1;
 v9 = (unsigned __int8)byte_20001E64[a2 + a1];
 v10 = a2 + a1;
 if ( v9 != byte_20001E78[a2 + a1] )
 {
  byte_20001E78[v8] = v9;
  byte_20001DDC[2 * v8] = -1;
  byte_20001DDC[2 * v8 + 1] = 0;
  sub_8005416(*a3, *((_DWORD *)a3 + 1), a3[8], a4, 0, v10, a5, a6);
  sub_804500C(v10, byte_20001DDC[2 * v8], 2);
 }
 v11 = sub_8045044(v10);
 sub_8005416(*a3, *((_DWORD *)a3 + 1), a3[8], a4, v11, v10, a5, a6);
}

/* @@ 0x0803E570 sub_803E570 | 150B | hexrays | callers(4): sub_8036142, sub_803DB9E, sub_803E6F2, sub_803E930 */
int __fastcall sub_803E570(int a1, int a2, char *a3, char *a4, int a5, _BYTE *a6, char *a7)
{
 int v7; // r7
 int v8; // r2
 unsigned __int8 v9; // r4
 unsigned __int8 v10; // r0
 int v12; // [sp+Ch] [bp-2Ch] BYREF
 char v13; // [sp+10h] [bp-28h]
 char v14; // [sp+11h] [bp-27h]
 int v15; // [sp+14h] [bp-24h] BYREF
 char v16; // [sp+18h] [bp-20h]
 char v17; // [sp+19h] [bp-1Fh]
 v15 = *((_DWORD *)a3 + 1);
 v16 = *a3;
 v17 = a3[8];
 v12 = *((_DWORD *)a4 + 1);
 v13 = *a4;
 v14 = a4[8];
 v7 = a2 + a1;
 v8 = (unsigned __int8)byte_20001E64[a2 + a1];
 v9 = a2 + a1;
 if ( v8 != byte_20001E78[a2 + a1] )
 {
  byte_20001E78[v7] = v8;
  byte_20001DDC[2 * v7] = -1;
  byte_20001DDC[2 * v7 + 1] = 0;
  sub_8005496(&v15, (int)&v12, a5, 0, v9, a6, a7);
  sub_804500C(v9, byte_20001DDC[2 * v7], 2);
 }
 v10 = sub_8045044(v9);
 return sub_8005496(&v15, (int)&v12, a5, v10, v9, a6, a7);
}

/* @@ 0x0803E606 sub_803E606 | 236B | hexrays | callers(1): sub_80592D0 */
unsigned int __fastcall sub_803E606(char a1, char a2, int a3)
{
 int v5; // r6
 int v6; // r9
 char *v7; // r5
 int v8; // r8
 unsigned __int8 v9; // r7
 unsigned int v10; // r0
 unsigned int v11; // r1
 int v12; // r10
 unsigned int v13; // r0
 unsigned int v14; // r1
 int v15; // r10
 int v17; // [sp+0h] [bp-28h]
 int v18; // [sp+0h] [bp-28h]
 v5 = a3 - 1 - (unsigned __int8)byte_20001103;
 v6 = 0;
 v7 = &byte_20001103;
 v8 = 52;
 do
 {
  v9 = v6 + a1;
  v10 = (unsigned __int8)*v7;
  v11 = (unsigned __int8)v7[1];
  if ( v11 >= v10 )
  {
   v13 = (unsigned __int8)v7[1];
   v14 = (unsigned __int8)*v7;
   if ( v14 >= v13 )
   {
    sub_802EEAC(v9, (unsigned __int8)(v5 + a2), 1);
    ++v6;
   }
   else
   {
    v15 = v14 + v5 - v13;
    v18 = (v15 + v5) / 2;
    do
     sub_802EEAC(v9, (unsigned __int8)(v5-- + a2), 1);
    while ( v18 < v5 );
    ++v6;
    for ( ; v15 < v5; --v5 )
     sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
   }
  }
  else
  {
   v12 = v10 + v5 - v11;
   v17 = (v12 + v5) / 2;
   do
    sub_802EEAC(v9, (unsigned __int8)(v5++ + a2), 1);
   while ( v5 < v17 );
   ++v6;
   for ( ; v5 < v12; ++v5 )
    sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
  }
  ++v7;
  --v8;
 }
 while ( v8 );
 return sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
}

/* @@ 0x0803E6F2 sub_803E6F2 | 548B | ghidra | callers(1): sub_803F40C | strings: CALLER; CALLED */
void sub_803E6F2(uint param_1,undefined1 param_2,byte *param_3,char *param_4,int param_5)
{
 char extraout_r0;
 char extraout_r0_00;
 uint uVar1;
 byte local_30 [8];
 byte *local_28;
 byte local_24;
 undefined1 local_23;
 undefined1 local_22;
 if (param_5 != 0) {
  local_30[3] = 0;
  local_23 = 0;
  local_22 = 0;
  local_30[0] = 5;
  local_30[1] = 0x14;
  local_30[2] = 0x48;
  local_30[4] = 3;
  local_24 = 6;
  local_28 = &aCaller_0;
  sub_803A5D4(local_30,local_30 + 4,'\0');
  sub_802FD88((uint)local_30[4],local_28,(uint)local_24,0,(char *)0x0);
  local_30[0] = extraout_r0 + local_30[0];
  local_30[1] = 0x14;
  local_24 = 1;
  local_28 = &DAT_0803e91c;
  local_30[4] = (char)param_1;
  sub_802FD88(param_1,&DAT_0803e91c,1,0,(char *)0x0);
  sub_803A5D4(local_30,local_30 + 4,'\0');
  local_30[0] = 0xf;
  local_30[1] = 0x24;
  local_30[2] = 0x90;
  local_30[4] = 3;
  uVar1 = sub_802FD28(param_5 + 0x1c,0xd);
  local_24 = (byte)uVar1;
  local_28 = (byte *)(param_5 + 0x1c);
  sub_803A5D4(local_30,local_30 + 4,'\0');
  local_30[0] = 0xf;
  local_30[1] = 0x34;
  local_30[2] = 0x90;
  local_30[4] = param_2;
  uVar1 = sub_802FD28(param_5 + 10,0x12);
  local_24 = (byte)uVar1;
  local_28 = (byte *)(param_5 + 10);
  sub_803E4F4(0,0,local_30 + 4,(uint)local_30[2],param_3,param_4);
  sub_803A65E(local_30,local_30 + 4,'\0',(uint)*param_3,*param_4);
  local_30[0] = 5;
  local_30[1] = 0x44;
  local_30[2] = 0x48;
  local_30[4] = 3;
  local_24 = 6;
  local_28 = &aCalled;
  sub_803A5D4(local_30,local_30 + 4,'\0');
  sub_802FD88((uint)local_30[4],local_28,(uint)local_24,0,(char *)0x0);
  local_30[0] = extraout_r0_00 + local_30[0];
  local_30[1] = 0x44;
  local_24 = 1;
  local_28 = &DAT_0803e91c;
  local_30[4] = (char)param_1;
  sub_802FD88(param_1,&DAT_0803e91c,1,0,(char *)0x0);
  sub_803A5D4(local_30,local_30 + 4,'\0');
  local_30[0] = 0xf;
  local_30[1] = 0x54;
  local_30[2] = 0x90;
  local_30[4] = 3;
  uVar1 = sub_802FD28(param_5 + 0x3c,0xd);
  local_24 = (byte)uVar1;
  local_28 = (byte *)(param_5 + 0x3c);
  sub_803A5D4(local_30,local_30 + 4,'\0');
  local_30[0] = 0xf;
  local_30[1] = 100;
  local_30[2] = 0x90;
  local_30[4] = param_2;
  uVar1 = sub_802FD28(param_5 + 0x2a,0x12);
  local_24 = (byte)uVar1;
  local_28 = (byte *)(param_5 + 0x2a);
  sub_803E4F4(1,0,local_30 + 4,(uint)local_30[2],param_3,param_4);
  sub_803A65E(local_30,local_30 + 4,'\0',(uint)*param_3,*param_4);
 }
 return;
}

/* @@ 0x0803E930 sub_803E930 | 704B | ghidra | callers(1): sub_803F40C | strings: RXRPT1; RXRPT2; FREQUENCY: */
void sub_803E930(uint param_1,undefined1 param_2,byte *param_3,char *param_4,int param_5)
{
 undefined1 uVar1;
 char extraout_r0;
 char extraout_r0_00;
 uint uVar2;
 byte local_30 [8];
 byte *local_28;
 byte local_24;
 undefined1 local_23;
 undefined1 local_22;
 if (param_5 != 0) {
  local_30[3] = 0;
  local_23 = 0;
  local_22 = 0;
  uVar1 = (undefined1)param_1;
  if ((int)((uint)*(byte *)(param_5 + 9) << 0x18) < 0) {
   local_30[0] = 5;
   local_30[1] = 0x14;
   local_30[2] = 0x48;
   if (param_1 == 7) {
    local_24 = 7;
    local_28 = &LAB_0803ec04;
   }
   else {
    local_24 = 10;
    local_28 = &aFrequency;
   }
   local_30[4] = uVar1;
   sub_803A5D4(local_30,local_30 + 4,'\0');
   local_30[0] = 0xf;
   local_30[1] = 0x24;
   local_30[2] = 0x48;
   local_30[4] = 3;
  }
  else {
   local_30[0] = 5;
   local_30[1] = 0x14;
   local_30[2] = 0x48;
   local_30[4] = 3;
   local_24 = 6;
   local_28 = &aRxrpt1;
   sub_803A5D4(local_30,local_30 + 4,'\0');
   sub_802FD88((uint)local_30[4],local_28,(uint)local_24,0,(char *)0x0);
   local_30[0] = extraout_r0 + local_30[0];
   local_30[1] = 0x14;
   local_24 = 1;
   local_28 = &DAT_0803ebf0;
   local_30[4] = uVar1;
   sub_802FD88(param_1,&DAT_0803ebf0,1,0,(char *)0x0);
   sub_803A5D4(local_30,local_30 + 4,'\0');
   local_30[0] = 0xf;
   local_30[1] = 0x24;
   local_30[2] = 0x90;
   local_30[4] = 3;
   uVar2 = sub_802FD28(param_5 + 0x1d,0xd);
   local_24 = (byte)uVar2;
   local_28 = (byte *)(param_5 + 0x1d);
   sub_803A5D4(local_30,local_30 + 4,'\0');
   local_30[0] = 0xf;
   local_30[1] = 0x34;
   local_30[2] = 0x90;
   local_30[4] = param_2;
   uVar2 = sub_802FD28(param_5 + 0xb,0x12);
   local_24 = (byte)uVar2;
   local_28 = (byte *)(param_5 + 0xb);
   sub_803E4F4(0,0,local_30 + 4,(uint)local_30[2],param_3,param_4);
   sub_803A65E(local_30,local_30 + 4,'\0',(uint)*param_3,*param_4);
   local_30[0] = 5;
   local_30[1] = 0x44;
   local_30[2] = 0x48;
   local_30[4] = 3;
   local_24 = 6;
   local_28 = &aRxrpt2;
   sub_803A5D4(local_30,local_30 + 4,'\0');
   sub_802FD88((uint)local_30[4],local_28,(uint)local_24,0,(char *)0x0);
   local_30[0] = extraout_r0_00 + local_30[0];
   local_30[1] = 0x44;
   local_24 = 1;
   local_28 = &DAT_0803ebf0;
   local_30[4] = uVar1;
   sub_802FD88(param_1,&DAT_0803ebf0,1,0,(char *)0x0);
   sub_803A5D4(local_30,local_30 + 4,'\0');
   local_30[0] = 0xf;
   local_30[1] = 0x54;
   local_30[2] = 0x90;
   local_30[4] = 3;
   uVar2 = sub_802FD28(param_5 + 0x3d,0xd);
   local_24 = (byte)uVar2;
   local_28 = (byte *)(param_5 + 0x3d);
   sub_803A5D4(local_30,local_30 + 4,'\0');
   local_30[0] = 0xf;
   local_30[1] = 100;
   local_30[2] = 0x90;
   local_30[4] = param_2;
   uVar2 = sub_802FD28(param_5 + 0x2b,0x12);
   local_24 = (byte)uVar2;
   local_28 = (byte *)(param_5 + 0x2b);
   sub_803E4F4(1,0,local_30 + 4,(uint)local_30[2],param_3,param_4);
   sub_803A65E(local_30,local_30 + 4,'\0',(uint)*param_3,*param_4);
   local_30[0] = 0x4d;
   local_30[1] = 0x45;
   local_30[2] = 0x38;
   local_30[4] = 2;
  }
  local_23 = 2;
  uVar2 = sub_802FD28(param_5 + 0x4a,10);
  local_24 = (byte)uVar2;
  local_28 = (byte *)(param_5 + 0x4a);
  sub_803A5D4(local_30,local_30 + 4,'\0');
 }
 return;
}

/* @@ 0x0803EC18 sub_803EC18 | 522B | hexrays | callers(1): sub_803F40C | strings: RX MESSAGE:; RX TIME: */
unsigned int __fastcall sub_803EC18(int a1, int a2, int a3)
{
 unsigned int result; // r0
 const char *v6; // r0
 unsigned __int8 v7; // r0
 unsigned __int8 v8; // r0
 const char *v9; // r0
 unsigned __int8 v10; // r0
 _DWORD *v11; // r0
 const char *v12; // r0
 unsigned __int8 v13; // r0
 unsigned __int8 v14; // [sp+0h] [bp-58h] BYREF
 char v15; // [sp+1h] [bp-57h]
 char v16; // [sp+2h] [bp-56h]
 char v17; // [sp+3h] [bp-55h]
 unsigned __int8 v18[4]; // [sp+4h] [bp-54h] BYREF
 const char *v19; // [sp+8h] [bp-50h]
 unsigned __int8 v20; // [sp+Ch] [bp-4Ch]
 char v21; // [sp+Dh] [bp-4Bh]
 char v22; // [sp+Eh] [bp-4Ah]
 _DWORD v23[18]; // [sp+10h] [bp-48h] BYREF
 result = ((int (__fastcall *)(_DWORD *, void *, int))loc_80306A8)(v23, &unk_803EE38, 56);
 if ( a3 )
 {
  v14 = 5;
  v15 = 20;
  v16 = 90;
  v17 = 12;
  v21 = 0;
  v22 = 0;
  v18[0] = a1;
  if ( a1 == 3 )
  {
   v20 = 12;
   v6 = "RX MESSAGE:";
  }
  else
  {
   v20 = 16;
   v6 = (const char *)&unk_803EE7C;
  }
  v19 = v6;
  sub_803A5D4(&v14, v18, 0);
  v14 = 15;
  v15 = 36;
  v16 = -112;
  v17 = 12;
  v21 = 0;
  v22 = 0;
  if ( byte_2000104D < 0 )
   v7 = 6;
  else
   v7 = 3;
  v18[0] = v7;
  sub_802FD28(a3 + 9, 20);
  v20 = v8;
  v19 = (const char *)(a3 + 9);
  sub_803A76A((char *)&v14, v18, 2, 1);
  v14 = 5;
  v15 = 68;
  v16 = 55;
  v17 = 12;
  v21 = 0;
  v22 = 0;
  v18[0] = a1;
  if ( a1 == 3 )
  {
   v20 = 9;
   v9 = "RX TIME:";
  }
  else
  {
   v20 = 10;
   v9 = (const char *)&unk_803EE98;
  }
  v19 = v9;
  sub_803A5D4(&v14, v18, 0);
  v14 = 15;
  v15 = 84;
  v16 = 76;
  v17 = 12;
  v21 = 0;
  v22 = 0;
  v18[0] = 3;
  sub_802FD28(a3 + 29, 10);
  v20 = v10;
  v19 = (const char *)(a3 + 29);
  sub_803A5D4(&v14, v18, 0);
  v14 = 91;
  v15 = 84;
  v16 = 35;
  v17 = 12;
  v21 = 0;
  v18[0] = a1;
  v22 = 0;
  if ( *(_BYTE *)(a3 + 39) )
  {
   v11 = &v23[*(unsigned __int8 *)(a3 + 39)];
   if ( a1 == 3 )
   {
    v20 = (unsigned __int8)sub_803071C((unsigned __int8 *)*(v11 - 1));
    v12 = (const char *)v23[*(unsigned __int8 *)(a3 + 39) - 1];
   }
   else
   {
    v20 = (unsigned __int8)sub_803071C((unsigned __int8 *)v11[6]);
    v12 = (const char *)v23[*(unsigned __int8 *)(a3 + 39) + 6];
   }
   v19 = v12;
   sub_803A5D4(&v14, v18, 0);
  }
  v14 = 15;
  v15 = 100;
  v16 = 56;
  v17 = 12;
  v21 = 0;
  v22 = 0;
  v18[0] = 3;
  sub_802FD28(a3 + 40, 8);
  v20 = v13;
  v19 = (const char *)(a3 + 40);
  return sub_803A5D4(&v14, v18, 0);
 }
 return result;
}

/* @@ 0x0803EEA4 sub_803EEA4 | 1168B | hexrays | callers(1): sub_803F40C | strings: ALT:; DST:; SSID:; COURSE:; SPEED: */
int __fastcall sub_803EEA4(int result, int a2, _BYTE *a3)
{
 int v3; // r4
 char v5; // r0
 char v6; // r0
 char v7; // r0
 const char *v8; // r0
 char v9; // r0
 const char *v10; // r0
 char v11; // r0
 char v12; // r0
 const char *v13; // r0
 char v14; // r0
 const char *v15; // r0
 char v16; // r0
 char v17; // r0
 unsigned int v18; // r0
 int v19; // r1
 bool v20; // zf
 unsigned __int8 v21; // [sp+8h] [bp-20h] BYREF
 char v22; // [sp+9h] [bp-1Fh]
 char v23; // [sp+Ah] [bp-1Eh]
 char v24; // [sp+Bh] [bp-1Dh]
 unsigned __int8 v25[4]; // [sp+Ch] [bp-1Ch] BYREF
 const char *v26; // [sp+10h] [bp-18h]
 char v27; // [sp+14h] [bp-14h]
 char v28; // [sp+15h] [bp-13h]
 char v29; // [sp+16h] [bp-12h]
 v3 = result;
 if ( a3 )
 {
  v21 = 90;
  v22 = 20;
  v23 = 60;
  v24 = 12;
  v28 = 2;
  v29 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 13), 10);
  v27 = v5;
  v26 = a3 + 13;
  sub_803A5D4(&v21, v25, 0);
  v21 = 84;
  v22 = 34;
  v23 = 66;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 23), 11);
  v27 = v6;
  v26 = a3 + 23;
  sub_803A5D4(&v21, v25, 0);
  v21 = 66;
  v22 = 48;
  v23 = 42;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  v27 = 3;
  v26 = (const char *)&loc_803F204;
  sub_803A5D4(&v21, v25, 0);
  v21 = 112;
  v22 = 48;
  v23 = 48;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 34), 6);
  v27 = v7;
  v26 = a3 + 34;
  sub_803A5D4(&v21, v25, 0);
  v21 = 66;
  v22 = 61;
  v23 = 42;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  if ( v3 == 3 )
  {
   v27 = 4;
   v8 = "ALT:";
  }
  else
  {
   v27 = 5;
   v8 = (const char *)&unk_8040514;
  }
  v26 = v8;
  sub_803A5D4(&v21, v25, 0);
  v21 = 112;
  v22 = 61;
  v23 = 48;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 61), 8);
  v27 = v9;
  v26 = a3 + 61;
  sub_803A5D4(&v21, v25, 0);
  v21 = 66;
  v22 = 74;
  v23 = 42;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  if ( v3 == 3 )
  {
   v27 = 4;
   v10 = "DST:";
  }
  else
  {
   v27 = 5;
   v10 = (const char *)&unk_8040524;
  }
  v26 = v10;
  sub_803A5D4(&v21, v25, 0);
  v21 = 112;
  v22 = 74;
  v23 = 48;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 40), 7);
  v27 = v11;
  v26 = a3 + 40;
  sub_803A5D4(&v21, v25, 0);
  v21 = 66;
  v22 = 87;
  v23 = 42;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  v27 = 5;
  v26 = "SSID:";
  sub_803A5D4(&v21, v25, 0);
  v21 = 112;
  v22 = 87;
  v23 = 48;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 47), 2);
  v27 = v12;
  v26 = a3 + 47;
  sub_803A5D4(&v21, v25, 0);
  v21 = 66;
  v22 = 100;
  v23 = 42;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  if ( v3 == 3 )
  {
   v27 = 7;
   v13 = "COURSE:";
  }
  else
  {
   v27 = 5;
   v13 = (const char *)&unk_803FD74;
  }
  v26 = v13;
  sub_803A5D4(&v21, v25, 0);
  v21 = 112;
  v22 = 100;
  v23 = 48;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 49), 4);
  v27 = v14;
  v26 = a3 + 49;
  sub_803A5D4(&v21, v25, 0);
  v21 = 66;
  v22 = 113;
  v23 = 42;
  v24 = 12;
  v28 = 2;
  v25[0] = 7;
  if ( v3 == 3 )
  {
   v27 = 6;
   v15 = "SPEED:";
  }
  else
  {
   v27 = 5;
   v15 = (const char *)&unk_8040534;
  }
  v26 = v15;
  sub_803A5D4(&v21, v25, 0);
  v21 = 112;
  v22 = 113;
  v23 = 48;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 53), 8);
  v27 = v16;
  v26 = a3 + 53;
  sub_803A5D4(&v21, v25, 0);
  v21 = 4;
  v22 = 113;
  v23 = 60;
  v24 = 12;
  v28 = 0;
  v25[0] = 7;
  sub_802FD28((int)(a3 + 69), 10);
  v27 = v17;
  v26 = a3 + 69;
  sub_803A5D4(&v21, v25, 0);
  v18 = (unsigned __int8)a3[9];
  if ( (v18 & 0x80) != 0 )
  {
   if ( (v18 & 0x40) != 0 && (v19 = (v18 >> 4) & 3) != 0 )
   {
    if ( v19 == 1 )
    {
     sub_802E7BC(
      0xAu,
      0x12u,
      (unsigned __int8)((a3[10] >> 4) + 1),
      (unsigned __int8)((a3[10] & 0xF) + 1),
      (v18 >> 6) & 1,
      0);
    }
    else if ( v19 == 2 )
    {
     sub_802E7BC(
      0xAu,
      0x12u,
      (unsigned __int8)((a3[10] >> 4) + 1),
      (unsigned __int8)((a3[10] & 0xF) + 1),
      (v18 >> 6) & 1,
      1);
    }
   }
   else
   {
    sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a3[10] & 0xF) + 1), (v18 >> 6) & 1, 0);
   }
  }
  result = (unsigned __int8)a3[11];
  v20 = result == 255;
  if ( result == 255 )
  {
   result = (unsigned __int8)a3[12];
   v20 = result == 255;
  }
  if ( !v20 )
   return sub_802F358(0x8Du, 0x5Bu, a3 + 11, 1, 0);
 }
 return result;
}

/* @@ 0x0803F338 sub_803F338 | 170B | hexrays | callers(1): sub_803F40C | strings: GPS MESSAGE: */
int __fastcall sub_803F338(int result, int a2, int a3)
{
 const char *v4; // r0
 unsigned __int8 v5; // r0
 char v6; // r0
 unsigned __int8 v7; // [sp+0h] [bp-18h] BYREF
 char v8; // [sp+1h] [bp-17h]
 char v9; // [sp+2h] [bp-16h]
 char v10; // [sp+3h] [bp-15h]
 unsigned __int8 v11[4]; // [sp+4h] [bp-14h] BYREF
 const char *v12; // [sp+8h] [bp-10h]
 char v13; // [sp+Ch] [bp-Ch]
 char v14; // [sp+Dh] [bp-Bh]
 char v15; // [sp+Eh] [bp-Ah]
 if ( a3 )
 {
  v7 = 5;
  v8 = 20;
  v9 = 92;
  v10 = 12;
  v14 = 0;
  v15 = 0;
  v11[0] = result;
  if ( result == 3 )
  {
   v13 = 12;
   v4 = "GPS MESSAGE:";
  }
  else
  {
   v13 = 14;
   v4 = (const char *)&unk_803F3FC;
  }
  v12 = v4;
  sub_803A5D4(&v7, v11, 0);
  v7 = 15;
  v8 = 36;
  v9 = -112;
  v10 = 12;
  v14 = 0;
  v15 = 0;
  if ( byte_2000104D < 0 )
   v5 = 6;
  else
   v5 = 3;
  v11[0] = v5;
  sub_802FD28(a3 + 9, 43);
  v13 = v6;
  v12 = (const char *)(a3 + 9);
  return sub_803A76A((char *)&v7, v11, 4, 3);
 }
 return result;
}

/* @@ 0x0803F40C sub_803F40C | 78B | hexrays | callers(1): sub_8036142 */
unsigned int __fastcall sub_803F40C(unsigned int a1, int a2, char a3, _BYTE *a4, char *a5, char *a6)
{
 int v7; // [sp+0h] [bp-10h]
 int v8; // [sp+0h] [bp-10h]
 if ( a1 == 1 )
 {
  sub_803E6F2(a2, a3, a4, a5, a6);
  return v7;
 }
 else if ( a1 )
 {
  if ( a1 == 3 )
  {
   return sub_803EC18(a2, a3, (int)a6);
  }
  else if ( a1 >= 3 )
  {
   if ( a1 == 5 )
   {
    return sub_803F338(a2, a3, (int)a6);
   }
   else if ( a1 >= 5 )
   {
    return (unsigned int)a4;
   }
   else
   {
    return sub_803EEA4(a2, a3, a6);
   }
  }
  else
  {
   sub_803E930(a2, a3, a4, a5, (int)a6);
   return v8;
  }
 }
 else
 {
  return (unsigned int)a4;
 }
}

/* @@ 0x0803F45C sub_803F45C | 1076B | hexrays | callers(2): sub_803A65E, sub_80400F0 | strings: DST: */
void __fastcall sub_803F45C(int a1, int a2, _BYTE *a3, char *a4, unsigned __int8 *a5)
{
 char v9; // r0
 char v10; // r0
 char v11; // r0
 const char *v12; // r0
 char v13; // r0
 char v14; // r0
 int v15; // r0
 unsigned __int8 v16; // r0
 char v17; // r0
 unsigned __int8 *v18; // r0
 unsigned __int8 v19; // r0
 char v20; // r0
 unsigned __int8 v21; // r0
 char v22; // r0
 char v23; // r0
 unsigned __int8 v24; // r0
 char v25; // r0
 unsigned __int8 v26; // r0
 char v27; // r0
 unsigned int v28; // r0
 int v29; // r1
 unsigned __int8 v30[4]; // [sp+8h] [bp-28h] BYREF
 unsigned __int8 v31[4]; // [sp+Ch] [bp-24h] BYREF
 const char *v32; // [sp+10h] [bp-20h]
 char v33; // [sp+14h] [bp-1Ch]
 char v34; // [sp+15h] [bp-1Bh]
 char v35; // [sp+16h] [bp-1Ah]
 if ( !a5 )
  return;
 v30[0] = 90;
 v30[1] = 20;
 v30[2] = 60;
 v30[3] = 12;
 v34 = 2;
 v35 = 0;
 v31[0] = 7;
 sub_802FD28((int)(a5 + 6), 10);
 v33 = v9;
 v32 = (const char *)(a5 + 6);
 sub_803A5D4(v30, v31, 0);
 qmemcpy(v30, "T\"B", 3);
 v34 = 2;
 v31[0] = 7;
 sub_802FD28((int)(a5 + 16), 11);
 v33 = v10;
 v32 = (const char *)(a5 + 16);
 sub_803A5D4(v30, v31, 0);
 qmemcpy(v30, "Z0", 2);
 v30[2] = 18;
 v34 = 2;
 v31[0] = 7;
 v33 = 3;
 v32 = (const char *)&loc_803F674;
 sub_803A5D4(v30, v31, 0);
 qmemcpy(v30, "p00", 3);
 v34 = 0;
 v31[0] = 7;
 sub_802FD28((int)(a5 + 27), 6);
 v33 = v11;
 v32 = (const char *)(a5 + 27);
 sub_803A5D4(v30, v31, 0);
 qmemcpy(v30, "N=", 2);
 v30[2] = 30;
 v34 = 2;
 v31[0] = 7;
 if ( a1 == 3 )
 {
  v33 = 4;
  v12 = "DST:";
 }
 else
 {
  v33 = 5;
  v12 = (const char *)&unk_8040524;
 }
 v32 = v12;
 sub_803A5D4(v30, v31, 0);
 qmemcpy(v30, "p=0", 3);
 v34 = 0;
 v31[0] = 7;
 sub_802FD28((int)(a5 + 38), 7);
 v33 = v13;
 v32 = (const char *)(a5 + 38);
 sub_803A5D4(v30, v31, 0);
 if ( a5[36] )
 {
  v30[0] = 4;
  v30[1] = 113;
  v30[2] = 29;
  v34 = 0;
  v31[0] = 3;
  sub_802FD28((int)(a5 + 33), 3);
  v33 = v14;
  v32 = (const char *)(a5 + 33);
  sub_803A5D4(v30, v31, 0);
 }
 v15 = a5[45];
 if ( !a5[45] )
 {
  if ( a5[36] )
   v16 = 38;
  else
   v16 = 4;
  v30[0] = v16;
  qmemcpy(&v30[1], "qx", 2);
  v34 = 0;
  v31[0] = 7;
  if ( a2 == 3 )
   v31[0] = 3;
  sub_802FD28((int)(a5 + 55), 19);
  v33 = v17;
  v18 = a5 + 55;
  goto LABEL_36;
 }
 switch ( v15 )
 {
  case 1:
   if ( a5[36] )
    v19 = 38;
   else
    v19 = 4;
   v30[0] = v19;
   qmemcpy(&v30[1], "qx", 2);
   v34 = 0;
   v31[0] = 7;
   sub_802FD28((int)(a5 + 55), 19);
   v33 = v20;
   v18 = a5 + 55;
LABEL_36:
   v32 = (const char *)v18;
   sub_803E4F4(0, 0, v31, v30[2], a3, a4);
   sub_803A65E(v30, v31, 0, (unsigned __int8)*a3, *a4);
   break;
  case 2:
   if ( a5[36] )
    v21 = 38;
   else
    v21 = 4;
   v30[0] = v21;
   qmemcpy(&v30[1], "qx", 2);
   v34 = 0;
   v31[0] = 7;
   if ( a1 == 3 )
    v31[0] = 3;
   sub_802FD28((int)(a5 + 55), 19);
   v33 = v22;
   v32 = (const char *)(a5 + 55);
   sub_803E4F4(0, 0, v31, v30[2], a3, a4);
   sub_803A65E(v30, v31, 0, (unsigned __int8)*a3, *a4);
   qmemcpy(v30, "_q6", 3);
   v31[0] = 7;
   v34 = 0;
   sub_802FD28((int)(a5 + 46), 9);
   v33 = v23;
   v32 = (const char *)(a5 + 46);
   sub_803A5D4(v30, v31, 0);
   break;
  case 3:
   if ( a5[36] )
    v24 = 38;
   else
    v24 = 4;
   v30[0] = v24;
   v30[1] = 113;
   v30[2] = 12;
   v34 = 0;
   v31[0] = 7;
   sub_802FD28((int)(a5 + 55), 2);
   v33 = v25;
   v32 = (const char *)(a5 + 55);
   sub_803A5D4(v30, v31, 0);
   if ( a5[36] )
    v26 = 52;
   else
    v26 = 18;
   v30[0] = v26;
   qmemcpy(&v30[1], "ql", 2);
   v34 = 0;
   v31[0] = 7;
   if ( a2 == 3 )
    v31[0] = 3;
   sub_802FD28((int)(a5 + 57), 16);
   v33 = v27;
   v18 = a5 + 57;
   goto LABEL_36;
 }
 v28 = a5[4];
 if ( (v28 & 0x80) != 0 )
 {
  if ( (v28 & 0x40) != 0 && (v29 = (v28 >> 4) & 3) != 0 )
  {
   if ( v29 == 1 )
   {
    sub_802E7BC(
     0xAu,
     0x12u,
     (unsigned __int8)((a5[5] >> 4) + 1),
     (unsigned __int8)((a5[5] & 0xF) + 1),
     (v28 >> 6) & 1,
     0);
   }
   else if ( v29 == 2 )
   {
    sub_802E7BC(
     0xAu,
     0x12u,
     (unsigned __int8)((a5[5] >> 4) + 1),
     (unsigned __int8)((a5[5] & 0xF) + 1),
     (v28 >> 6) & 1,
     1);
   }
  }
  else
  {
   sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a5[5] & 0xF) + 1), (v28 >> 6) & 1, 0);
  }
 }
}

/* @@ 0x0803F890 sub_803F890 | 1216B | hexrays | callers(1): sub_80400F0 | strings: ALT:; DST:; SSID:; COURSE:; SPEED: */
int __fastcall sub_803F890(int result, _BYTE *a2)
{
 int v2; // r4
 char v4; // r0
 char v5; // r0
 char v6; // r0
 const char *v7; // r0
 char v8; // r0
 const char *v9; // r0
 char v10; // r0
 char v11; // r0
 const char *v12; // r0
 char v13; // r0
 const char *v14; // r0
 char v15; // r0
 char v16; // r0
 char v17; // r0
 char v18; // r0
 unsigned int v19; // r0
 int v20; // r1
 bool v21; // zf
 unsigned __int8 v22[4]; // [sp+8h] [bp-20h] BYREF
 unsigned __int8 v23[4]; // [sp+Ch] [bp-1Ch] BYREF
 const char *v24; // [sp+10h] [bp-18h]
 char v25; // [sp+14h] [bp-14h]
 char v26; // [sp+15h] [bp-13h]
 char v27; // [sp+16h] [bp-12h]
 v2 = result;
 if ( a2 )
 {
  v22[0] = 90;
  v22[1] = 20;
  v22[2] = 60;
  v22[3] = 12;
  v26 = 2;
  v27 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 6), 10);
  v25 = v4;
  v24 = a2 + 6;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "T\"B", 3);
  v26 = 2;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 16), 11);
  v25 = v5;
  v24 = a2 + 16;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "Z0", 2);
  v22[2] = 18;
  v26 = 2;
  v23[0] = 7;
  v25 = 3;
  v24 = (const char *)&loc_803FCE4;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "p00", 3);
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 27), 6);
  v25 = v6;
  v24 = a2 + 27;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "N=", 2);
  v22[2] = 30;
  v26 = 2;
  v23[0] = 7;
  if ( v2 == 3 )
  {
   v25 = 4;
   v7 = "ALT:";
  }
  else
  {
   v25 = 5;
   v7 = (const char *)&unk_8040514;
  }
  v24 = v7;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "p=0", 3);
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 38), 8);
  v25 = v8;
  v24 = a2 + 38;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "NJ", 2);
  v22[2] = 30;
  v26 = 2;
  v23[0] = 7;
  if ( v2 == 3 )
  {
   v25 = 4;
   v9 = "DST:";
  }
  else
  {
   v25 = 5;
   v9 = (const char *)&unk_8040524;
  }
  v24 = v9;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "pJ0", 3);
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 46), 7);
  v25 = v10;
  v24 = a2 + 46;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "NW", 2);
  v22[2] = 30;
  v26 = 2;
  v23[0] = 7;
  v25 = 5;
  v24 = "SSID:";
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "pW", 2);
  v22[2] = 12;
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 53), 2);
  v25 = v11;
  v24 = a2 + 53;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "Bd*", 3);
  v26 = 2;
  v23[0] = 7;
  if ( v2 == 3 )
  {
   v25 = 7;
   v12 = "COURSE:";
  }
  else
  {
   v25 = 5;
   v12 = (const char *)&unk_803FD74;
  }
  v24 = v12;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "pd", 2);
  v22[2] = 24;
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 55), 4);
  v25 = v13;
  v24 = a2 + 55;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "Hq$", 3);
  v26 = 2;
  v23[0] = 7;
  if ( v2 == 3 )
  {
   v25 = 6;
   v14 = "SPEED:";
  }
  else
  {
   v25 = 5;
   v14 = (const char *)&unk_8040534;
  }
  v24 = v14;
  sub_803A5D4(v22, v23, 0);
  qmemcpy(v22, "pq0", 3);
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 59), 8);
  v25 = v15;
  v24 = a2 + 59;
  sub_803A5D4(v22, v23, 0);
  v22[0] = 4;
  qmemcpy(&v22[1], "W<", 2);
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 69), 10);
  v25 = v16;
  v24 = a2 + 69;
  sub_803A5D4(v22, v23, 0);
  v22[0] = 4;
  qmemcpy(&v22[1], "d6", 2);
  v26 = 0;
  v23[0] = 7;
  sub_802FD28((int)(a2 + 79), 9);
  v25 = v17;
  v24 = a2 + 79;
  sub_803A5D4(v22, v23, 0);
  if ( a2[36] )
  {
   v22[0] = 4;
   v22[1] = 113;
   v22[2] = 17;
   v26 = 0;
   v23[0] = 3;
   sub_802FD28((int)(a2 + 33), 3);
   v25 = v18;
   v24 = a2 + 33;
   sub_803A5D4(v22, v23, 0);
  }
  v19 = (unsigned __int8)a2[4];
  if ( (v19 & 0x80) != 0 )
  {
   if ( (v19 & 0x40) != 0 && (v20 = (v19 >> 4) & 3) != 0 )
   {
    if ( v20 == 1 )
    {
     sub_802E7BC(
      0xAu,
      0x12u,
      (unsigned __int8)((a2[5] >> 4) + 1),
      (unsigned __int8)((a2[5] & 0xF) + 1),
      (v19 >> 6) & 1,
      0);
    }
    else if ( v20 == 2 )
    {
     sub_802E7BC(
      0xAu,
      0x12u,
      (unsigned __int8)((a2[5] >> 4) + 1),
      (unsigned __int8)((a2[5] & 0xF) + 1),
      (v19 >> 6) & 1,
      1);
    }
   }
   else
   {
    sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a2[5] & 0xF) + 1), (v19 >> 6) & 1, 0);
   }
  }
  result = (unsigned __int8)a2[67];
  v21 = result == 255;
  if ( result == 255 )
  {
   result = (unsigned __int8)a2[68];
   v21 = result == 255;
  }
  if ( !v21 )
   return sub_802F358(0x8Eu, 0x5Cu, a2 + 67, 1, 0);
 }
 return result;
}

/* @@ 0x0803FD7C sub_803FD7C | 880B | hexrays | callers(1): sub_80400F0 | strings: ALT:; SPEED:; TIME: */
void __fastcall sub_803FD7C(int a1, unsigned __int8 *a2)
{
 char v4; // r0
 char v5; // r0
 char v6; // r0
 const char *v7; // r0
 char v8; // r0
 const char *v9; // r0
 char v10; // r0
 const char *v11; // r0
 char v12; // r0
 char v13; // r0
 char v14; // r0
 unsigned int v15; // r0
 int v16; // r1
 unsigned __int8 v17[4]; // [sp+8h] [bp-20h] BYREF
 unsigned __int8 v18[4]; // [sp+Ch] [bp-1Ch] BYREF
 int (*v19)(); // [sp+10h] [bp-18h]
 char v20; // [sp+14h] [bp-14h]
 char v21; // [sp+15h] [bp-13h]
 char v22; // [sp+16h] [bp-12h]
 if ( a2 )
 {
  v17[0] = 90;
  v17[1] = 20;
  v17[2] = 60;
  v17[3] = 12;
  v21 = 2;
  v22 = 0;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 6), 10);
  v20 = v4;
  v19 = (int (*)())(a2 + 6);
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "T\"B", 3);
  v21 = 2;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 16), 11);
  v20 = v5;
  v19 = (int (*)())(a2 + 16);
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "Z0", 2);
  v17[2] = 18;
  v21 = 2;
  v18[0] = 7;
  v20 = 3;
  v19 = sub_80401B8;
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "p00", 3);
  v21 = 0;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 27), 6);
  v20 = v6;
  v19 = (int (*)())(a2 + 27);
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "N=", 2);
  v17[2] = 30;
  v21 = 2;
  v18[0] = 7;
  if ( a1 == 3 )
  {
   v20 = 4;
   v7 = "ALT:";
  }
  else
  {
   v20 = 5;
   v7 = (const char *)&unk_8040514;
  }
  v19 = (int (*)())v7;
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "p=0", 3);
  v21 = 0;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 38), 8);
  v20 = v8;
  v19 = (int (*)())(a2 + 38);
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "HJ$", 3);
  v21 = 2;
  v18[0] = 7;
  if ( a1 == 3 )
  {
   v20 = 6;
   v9 = "SPEED:";
  }
  else
  {
   v20 = 5;
   v9 = (const char *)&unk_8040534;
  }
  v19 = (int (*)())v9;
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "pJ0", 3);
  v21 = 0;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 50), 8);
  v20 = v10;
  v19 = (int (*)())(a2 + 50);
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "NW", 2);
  v17[2] = 30;
  v18[0] = 7;
  v21 = 2;
  v20 = 5;
  if ( a1 == 3 )
   v11 = "TIME:";
  else
   v11 = (const char *)&unk_8040544;
  v19 = (int (*)())v11;
  sub_803A5D4(v17, v18, 0);
  qmemcpy(v17, "pW0", 3);
  v21 = 0;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 58), 8);
  v20 = v12;
  v19 = (int (*)())(a2 + 58);
  sub_803A5D4(v17, v18, 0);
  v17[0] = 28;
  v17[1] = 81;
  v17[2] = 24;
  v21 = 1;
  v18[0] = 7;
  sub_802FD28((int)(a2 + 46), 4);
  v20 = v13;
  v19 = (int (*)())(a2 + 46);
  sub_803A5D4(v17, v18, 0);
  if ( a2[36] )
  {
   v17[0] = 4;
   v17[1] = 113;
   v17[2] = 19;
   v21 = 0;
   v18[0] = 3;
   sub_802FD28((int)(a2 + 33), 3);
   v20 = v14;
   v19 = (int (*)())(a2 + 33);
   sub_803A5D4(v17, v18, 0);
  }
  v15 = a2[4];
  if ( (v15 & 0x80) != 0 )
  {
   if ( (v15 & 0x40) != 0 && (v16 = (v15 >> 4) & 3) != 0 )
   {
    if ( v16 == 1 )
    {
     sub_802E7BC(
      0xAu,
      0x12u,
      (unsigned __int8)((a2[5] >> 4) + 1),
      (unsigned __int8)((a2[5] & 0xF) + 1),
      (v15 >> 6) & 1,
      0);
    }
    else if ( v16 == 2 )
    {
     sub_802E7BC(
      0xAu,
      0x12u,
      (unsigned __int8)((a2[5] >> 4) + 1),
      (unsigned __int8)((a2[5] & 0xF) + 1),
      (v15 >> 6) & 1,
      1);
    }
   }
   else
   {
    sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a2[5] & 0xF) + 1), (v15 >> 6) & 1, 0);
   }
  }
 }
}

/* @@ 0x080400F0 sub_80400F0 | 48B | hexrays | callers(1): sub_8036142 */
void __fastcall sub_80400F0(unsigned int a1, int a2, int a3, _BYTE *a4, char *a5, unsigned __int8 *a6)
{
 if ( a1 )
 {
  if ( a1 == 2 )
  {
   sub_803F45C(a2, a3, a4, a5, a6);
  }
  else if ( a1 < 2 )
  {
   sub_803F890(a2, a6);
  }
 }
 else
 {
  sub_803FD7C(a2, a6);
 }
}

/* @@ 0x08040120 sub_8040120 | 152B | hexrays | callers(2): sub_8036142, sub_8040476 */
unsigned __int8 *__fastcall sub_8040120(unsigned __int8 *a1, int a2, int a3)
{
 unsigned __int8 v6; // r1
 unsigned __int8 v7; // r3
 unsigned __int8 v8; // r0
 int v9; // r3
 int v11; // [sp+0h] [bp-18h]
 int v12; // [sp+0h] [bp-18h]
 sub_802F0FA(*a1, a1[1], a1[2]);
 sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 1), a1[1], a1[2]);
 sub_802EEAC(*a1, a1[1], a1[2]);
 sub_802EEAC(*a1, (unsigned __int8)(a1[2] + a1[1] - 1), a1[2]);
 if ( a3 == 1 )
 {
  v6 = a1[1] + 1;
  v7 = a1[2] - 2;
  v8 = *a1 + 1;
  if ( a2 != 1 )
  {
   sub_802FBE8(v8, v6, v7, v7, 1);
   return (unsigned __int8 *)v12;
  }
  sub_802FBE8(v8, v6, v7, v7, 1);
  v9 = 1;
  return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, v9);
 }
 if ( a2 == 1 )
 {
  v9 = a3;
  return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, v9);
 }
 return (unsigned __int8 *)v11;
}

/* @@ 0x080401B8 sub_80401B8 | 4B | hexrays | callers(0):  */
int __fastcall sub_80401B8(int a1, int a2)
{
 int v2; // r7
 return sub_80401BC(a1, a2, v2);
}

/* @@ 0x080401BC sub_80401BC | 120B | hexrays | callers(7): sub_8034ED4, sub_8035074, sub_803520E, sub_8035E50, sub_8036142 */
__int64 __fastcall sub_80401BC(unsigned int a1, int a2, int a3, int a4, unsigned __int16 a5, int a6)
{
 int v10; // r2
 int v11; // r3
 unsigned __int8 v13[40]; // [sp+0h] [bp-28h] BYREF
 sub_803C078(0, 0, (int)&unk_804C024, 0);
 *(_DWORD *)v13 = 246808585;
 sub_803A48C(v13, 21, v10, v11);
 sub_803E360(a1, a2, a6);
 if ( a3 == 2 )
 {
  if ( !byte_2000106D )
   goto LABEL_6;
  goto LABEL_5;
 }
 if ( a3 == 1 )
LABEL_5:
  sub_80402C2(a5, a4);
LABEL_6:
 sub_803C078(0xBFu, 0, (int)&unk_804C02C, 0);
 return *(_QWORD *)v13;
}

/* @@ 0x08040234 sub_8040234 | 142B | ghidra | callers(5): sub_8034ED4, sub_8035074, sub_8035E50, sub_8036142, sub_803A12C */
void sub_8040234(uint param_1,int param_2)
{
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 byte local_10 [8];
 undefined1 *puStack_8;
 local_10[0] = 0xa4;
 local_10[1] = 0xf;
 local_10[2] = 6;
 local_10[3] = 0x71;
 sub_803A884(local_10,param_1,param_2,1);
 local_10[0] = 0xab;
 local_10[1] = 0xf;
 local_10[2] = 0x1d;
 local_10[3] = 0x27;
 sub_803A48C(local_10,0x2a,extraout_r2,extraout_r3);
 sub_802FC9C(0xb4,0x1d,(undefined4 *)&DAT_080404f4,1);
 local_10[0] = 0xab;
 local_10[1] = 0x3b;
 local_10[2] = 0x1d;
 local_10[3] = 0x27;
 sub_803A48C(local_10,0x2a,extraout_r2_00,extraout_r3_00);
 sub_802FC9C(0xb4,0x49,(undefined4 *)&DAT_080404f8,1);
 local_10[4] = 0xab;
 local_10[5] = 0x69;
 local_10[6] = 0x1d;
 local_10[7] = 0x17;
 puStack_8 = &LAB_0804bdcc;
 sub_803AA9A(local_10 + 4,0x2a,(byte *)0x0,&puStack_8,'\x05','\x04');
 return;
}

/* @@ 0x080402C2 sub_80402C2 | 144B | hexrays | callers(1): sub_80401BC */
unsigned int __fastcall sub_80402C2(int a1, int a2)
{
 _BYTE v5[4]; // [sp+0h] [bp-30h] BYREF
 unsigned __int8 v6[2]; // [sp+4h] [bp-2Ch] BYREF
 _BYTE v7[2]; // [sp+6h] [bp-2Ah] BYREF
 unsigned __int8 v8[12]; // [sp+8h] [bp-28h] BYREF
 unsigned __int8 v9[4]; // [sp+14h] [bp-1Ch] BYREF
 unsigned __int8 *v10; // [sp+18h] [bp-18h]
 unsigned __int8 v11; // [sp+1Ch] [bp-14h]
 char v12; // [sp+1Dh] [bp-13h]
 char v13; // [sp+1Eh] [bp-12h]
 sub_8030648(v8, 0xAu);
 v5[0] = 0;
 sub_8040352(a1, v8, v5);
 v8[v5[0]++] = 47;
 sub_8040352(a2, v8, v5);
 v8[v5[0]] = 0;
 v6[0] = -118;
 v6[1] = 4;
 qmemcpy(v7, "3\n", sizeof(v7));
 v12 = 2;
 v13 = 0;
 v9[0] = 2;
 v11 = (unsigned __int8)sub_803071C(v8);
 v10 = v8;
 sub_8030046(v8, v11);
 return sub_803A5D4(v6, v9, 1);
}

/* @@ 0x08040352 sub_8040352 | 108B | hexrays | callers(1): sub_80402C2 */
signed int __fastcall sub_8040352(signed int result, int a2, _BYTE *a3)
{
 unsigned int v3; // r3
 int v4; // r4
 int v5; // r6
 int v6; // r7
 bool v7; // zf
 int v8; // r7
 int v9; // r6
 if ( (unsigned int)result < 0x2710 )
 {
  v3 = 0;
  v4 = 1000;
  v5 = 0;
  while ( 1 )
  {
   if ( !(result / v4) )
    goto LABEL_12;
   do
   {
    v6 = result / v4;
    if ( !v5 )
     goto LABEL_11;
    v7 = v6 == 0;
    if ( !v6 )
     v7 = v3 == 3;
    if ( v7 )
    {
     v8 = (unsigned __int8)*a3;
     *a3 = v8 + 1;
     *(_BYTE *)(v8 + a2) = result + 48;
    }
    else
    {
LABEL_11:
     v9 = (unsigned __int8)*a3;
     *a3 = v9 + 1;
     *(_BYTE *)(v9 + a2) = v6 + 48;
     result = (unsigned __int16)(result % v4);
     v5 = 1;
    }
LABEL_12:
    ++v3;
    v4 = (unsigned __int16)(v4 / 10);
    if ( v3 >= 4 )
     return result;
   }
   while ( v5 );
  }
 }
 return result;
}

/* @@ 0x080403BE sub_80403BE | 184B | hexrays | callers(4): sub_8040234, sub_805C4E0, sub_805CB94, sub_805D6B8 */
unsigned __int8 *__fastcall sub_80403BE(unsigned int a1, unsigned int a2)
{
 int v2; // r2
 int v3; // r3
 int v4; // r2
 int v5; // r3
 unsigned __int8 v7; // [sp+8h] [bp-10h] BYREF
 char v8; // [sp+9h] [bp-Fh]
 char v9; // [sp+Ah] [bp-Eh]
 char v10; // [sp+Bh] [bp-Dh]
 unsigned __int8 v11[4]; // [sp+Ch] [bp-Ch] BYREF
 void *v12; // [sp+10h] [bp-8h] BYREF
 v7 = -101;
 v8 = 7;
 v9 = 6;
 v10 = 113;
 sub_803A884(&v7, a1, a2 | 0x100000000LL);
 v7 = -94;
 v8 = 7;
 v9 = 29;
 v10 = 39;
 sub_803A48C(&v7, 42, v2, v3);
 sub_802FC9C(171, 0x15u, (int)&unk_80404F4, 1);
 v7 = -94;
 v8 = 51;
 v9 = 29;
 v10 = 39;
 sub_803A48C(&v7, 42, v4, v5);
 sub_802FC9C(171, 0x41u, (int)&unk_80404F8, 1);
 v11[0] = -94;
 v11[1] = 97;
 v11[2] = 29;
 v11[3] = 23;
 v12 = &unk_804BDCC;
 return sub_803AA9A(v11, 42, 0, (int *)&v12, 5, 4);
}

/* @@ 0x08040476 sub_8040476 | 48B | hexrays | callers(1): sub_8043F1C */
unsigned __int8 *__fastcall sub_8040476(unsigned __int8 *a1, int a2, int a3, int a4)
{
 if ( a2 == 1 )
  return sub_8040120(a1, a3, a4);
 if ( a3 == 1 )
  return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, 0);
 return (unsigned __int8 *)a4;
}

/* @@ 0x080404A6 sub_80404A6 | 78B | hexrays | callers(61): sub_8034ED4, sub_8035074, sub_803520E, sub_8035E50, sub_8036142 */
char *__fastcall sub_80404A6(char *result, char *a2, bool *a3)
{
 char v3; // r1
 char v4; // r4
 int v5; // r1
 if ( (byte_2000104D & 0x40) == 0 )
 {
  if ( !a2 )
   goto LABEL_18;
  if ( (byte_2000104D & 0x80) == 0 )
  {
   v4 = 3;
LABEL_17:
   *a2 = v4;
   goto LABEL_18;
  }
LABEL_16:
  v4 = 7;
  goto LABEL_17;
 }
 if ( (byte_2000104D & 0x80) == 0 )
 {
  if ( a2 )
   *a2 = 3;
  if ( a3 )
  {
   *a3 = 0;
LABEL_7:
   if ( !result )
    return result;
   v3 = 3;
   goto LABEL_9;
  }
  return result;
 }
 if ( a2 )
  goto LABEL_16;
LABEL_18:
 if ( a3 )
 {
  v5 = ((unsigned __int8)byte_2000104D >> 6) & 1;
  *a3 = (byte_2000104D & 0x40) != 0;
  if ( v5 != 1 )
   goto LABEL_7;
  if ( result )
  {
   v3 = 7;
LABEL_9:
   *result = v3;
  }
 }
 return result;
}

/* @@ 0x0804054C nullsub_2 | 2B | hexrays | callers(1): sub_80643B8 */
void nullsub_2()
{
 ;
}

/* @@ 0x0804054E sub_804054E | 470B | hexrays | callers(1): sub_8031BA6 */
int sub_804054E()
{
 int v0; // r5
 unsigned __int8 *v1; // r0
 unsigned __int8 *v2; // r0
 int v3; // t1
 void (*v4)(void); // r0
 int v5; // t1
 int v6; // r0
 bool v7; // zf
 int v8; // r5
 unsigned __int8 *v9; // r1
 unsigned __int8 *v10; // r1
 int v11; // t1
 void (*v12)(void); // r0
 unsigned __int8 *v13; // r1
 int v14; // t1
 bool v15; // zf
 int v16; // t1
 int v17; // t1
 int v18; // t1
 bool v19; // zf
 int v20; // t1
 int v21; // t1
 int v22; // r0
 void (*v23)(void); // r0
 bool v24; // zf
 bool v25; // zf
 int v26; // r0
 void (*v27)(void); // r0
 bool v28; // zf
 bool v29; // zf
 bool v30; // zf
 int v31; // r0
 void (*v32)(void); // r0
 bool v33; // zf
 bool v34; // zf
 int result; // r0
 bool v36; // zf
 bool v37; // zf
 sub_803E438();
 byte_20001F74 = byte_2000104E;
 byte_20001F75 = byte_200010DC;
 byte_20001F76 = byte_200010E1;
 v0 = 0;
 v1 = (unsigned __int8 *)&unk_8040738;
 while ( 1 )
 {
  v3 = *v1;
  v2 = v1 + 8;
  if ( v3 == (unsigned __int8)byte_2000104E )
   break;
  ++v0;
  v5 = *v2;
  v1 = v2 + 8;
  if ( v5 == (unsigned __int8)byte_2000104E )
   break;
  if ( ++v0 >= 34 )
   goto LABEL_9;
 }
 v4 = (void (*)(void))*((_DWORD *)&unk_8040738 + 2 * v0 + 1);
 if ( v4 )
 {
  if ( byte_2000104E != 18 )
  {
   byte_20001F72 = 0;
   byte_20001F73 = 0;
  }
  v4();
 }
LABEL_9:
 v6 = *((unsigned __int8 *)&unk_8040738 + 8 * v0);
 v7 = v6 == 1;
 if ( v6 != 1 )
  v7 = v6 == 2;
 if ( v7 )
 {
  v8 = 0;
  v9 = (unsigned __int8 *)&unk_8040849;
  while ( 1 )
  {
   v11 = *v9;
   v10 = v9 + 8;
   if ( v11 == (unsigned __int8)byte_200010DC )
    break;
   ++v8;
   v14 = *v10;
   v13 = v10 + 8;
   v15 = v14 == (unsigned __int8)byte_200010DC;
   if ( v14 != (unsigned __int8)byte_200010DC )
   {
    ++v8;
    v16 = *v13;
    v13 += 8;
    v15 = v16 == (unsigned __int8)byte_200010DC;
   }
   if ( !v15 )
   {
    ++v8;
    v17 = *v13;
    v13 += 8;
    v15 = v17 == (unsigned __int8)byte_200010DC;
   }
   if ( v15 )
    break;
   ++v8;
   v18 = *v13;
   v9 = v13 + 8;
   v19 = v18 == (unsigned __int8)byte_200010DC;
   if ( v18 != (unsigned __int8)byte_200010DC )
   {
    ++v8;
    v20 = *v9;
    v9 += 8;
    v19 = v20 == (unsigned __int8)byte_200010DC;
   }
   if ( !v19 )
   {
    ++v8;
    v21 = *v9;
    v9 += 8;
    v19 = v21 == (unsigned __int8)byte_200010DC;
   }
   if ( v19 )
    break;
   if ( ++v8 >= 21 )
    goto LABEL_28;
  }
  v12 = (void (*)(void))*((_DWORD *)&unk_8040848 + 2 * v8 + 1);
  if ( v12 )
   v12();
 }
LABEL_28:
 v22 = 0;
 if ( byte_2000128E == 1 )
  goto LABEL_29;
 v22 = 1;
 v24 = byte_2000128E == 3;
 if ( byte_2000128E != 3 )
 {
  v22 = 2;
  v24 = byte_2000128E == 2;
 }
 if ( v24 )
  goto LABEL_29;
 v22 = 3;
 v25 = byte_2000128E == 4;
 if ( byte_2000128E != 4 )
 {
  v22 = 4;
  v25 = byte_2000128E == 5;
 }
 if ( !v25 )
 {
  v22 = 5;
  v25 = byte_2000128E == 0;
 }
 if ( v25 )
 {
LABEL_29:
  v23 = (void (*)(void))*((_DWORD *)&unk_80408F0 + 2 * v22 + 1);
  if ( v23 )
   v23();
 }
 v26 = 0;
 if ( byte_20001360 == 1 )
  goto LABEL_40;
 v26 = 1;
 v28 = byte_20001360 == 2;
 if ( byte_20001360 != 2 )
 {
  v26 = 2;
  v28 = byte_20001360 == 3;
 }
 if ( v28 )
  goto LABEL_40;
 v26 = 3;
 v29 = byte_20001360 == 4;
 if ( byte_20001360 != 4 )
 {
  v26 = 4;
  v29 = byte_20001360 == 5;
 }
 if ( v29 )
  goto LABEL_40;
 v26 = 5;
 v30 = byte_20001360 == 6;
 if ( byte_20001360 != 6 )
 {
  v26 = 6;
  v30 = byte_20001360 == 7;
 }
 if ( !v30 )
 {
  v26 = 7;
  v30 = byte_20001360 == 0;
 }
 if ( v30 )
 {
LABEL_40:
  v27 = (void (*)(void))*((_DWORD *)&unk_8040928 + 2 * v26 + 1);
  if ( v27 )
   v27();
 }
 v31 = 0;
 if ( byte_200013B8 == 1 )
  goto LABEL_54;
 v31 = 1;
 v33 = byte_200013B8 == 3;
 if ( byte_200013B8 != 3 )
 {
  v31 = 2;
  v33 = byte_200013B8 == 2;
 }
 if ( v33 )
  goto LABEL_54;
 v31 = 3;
 v34 = byte_200013B8 == 4;
 if ( byte_200013B8 != 4 )
 {
  v31 = 4;
  v34 = byte_200013B8 == 5;
 }
 if ( !v34 )
 {
  v31 = 5;
  v34 = byte_200013B8 == 0;
 }
 if ( v34 )
 {
LABEL_54:
  v32 = (void (*)(void))*((_DWORD *)&unk_8040968 + 2 * v31 + 1);
  if ( v32 )
   v32();
 }
 result = 0;
 if ( byte_200013C7 == 1 )
  goto LABEL_65;
 result = 1;
 v36 = byte_200013C7 == 0;
 if ( byte_200013C7 )
 {
  result = 2;
  v36 = *(unsigned __int8 *)sub_80409A8 == (unsigned __int8)byte_200013C7;
 }
 if ( v36 )
  goto LABEL_65;
 result = 3;
 v37 = loc_80409B0 == (unsigned __int8)byte_200013C7;
 if ( loc_80409B0 != (unsigned __int8)byte_200013C7 )
 {
  result = 4;
  v37 = loc_80409B8 == (unsigned __int8)byte_200013C7;
 }
 if ( !v37 )
 {
  result = 5;
  v37 = loc_80409C0 == (unsigned __int8)byte_200013C7;
 }
 if ( v37 )
 {
LABEL_65:
  result = *((_DWORD *)&unk_8040998 + 2 * result + 1);
  if ( result )
   return ((int (*)(void))result)();
 }
 return result;
}

/* @@ 0x08040724 sub_8040724 | 4B | hexrays | callers(1): sub_805FE70 */
char *sub_8040724()
{
 return &byte_20001F74;
}

/* @@ 0x080409A8 sub_80409A8 | 210B | hexrays | callers(2): sub_8031DD8, sub_80647CE */
int __fastcall sub_80409A8(unsigned int a1, int *a2)
{
 int v4; // r8
 int v5; // r5
 int v6; // r0
 int v7; // r1
 int v8; // r0
 unsigned int v9; // r0
 unsigned int v10; // r2
 int v11; // r0
 _DWORD v13[16]; // [sp+0h] [bp-40h] BYREF
 ((void (__fastcall *)(_DWORD *, void *, int))loc_80306A8)(v13, &unk_8040A84, 36);
 v4 = sub_8033318(a1);
 if ( !HIBYTE(word_20013444) )
 {
  if ( v4 < 0 )
   return v4;
  v5 = (int)*(&off_8066F70 + v4);
  sub_80333F0();
  if ( v4 == (unsigned __int16)word_2001344A )
  {
   *a2 = 1;
LABEL_21:
   a2[1] = *(unsigned __int8 *)(v5 + 9);
   a2[2] = *(unsigned __int8 *)(v5 + 9);
   a2[6] = *(unsigned __int8 *)(v5 + 11);
   a2[7] = *(unsigned __int8 *)(v5 + 10);
   a2[8] = 0;
   return sub_803340E(0);
  }
  if ( (*(_BYTE *)(v5 + 6) & 0x20) != 0 )
  {
   *a2 = 4;
  }
  else
  {
   v6 = *(_BYTE *)(v5 + 6) & 0x16;
   *a2 = v6;
   if ( v6 != 4 )
    goto LABEL_21;
  }
  v7 = *(unsigned __int8 *)(v5 + 8);
  if ( *(_BYTE *)(v5 + 8) )
  {
   v8 = v13[((int)(unsigned __int8)byte_8066F14[*(unsigned __int8 *)(v5 + 8)] >> 4) - 2];
   if ( v8 == 16 )
    --v7;
  }
  else if ( (*(_BYTE *)(v5 + 6) & 0x40) != 0 )
  {
   v8 = 1;
  }
  else
  {
   v8 = 2;
  }
  a2[3] = v8;
  a2[4] = v7;
  if ( (*(_BYTE *)(v5 + 6) & 0x80) != 0 )
  {
   v9 = *(_DWORD *)v5 - HIDWORD(qword_2001344C);
   v10 = 2 * (v9 / 2);
   if ( v9 != v10 )
   {
    a2[5] = v10;
    goto LABEL_21;
   }
   v11 = v10 - 2;
  }
  else
  {
   v11 = -1;
  }
  a2[5] = v11;
  goto LABEL_21;
 }
 return -25;
}

/* @@ 0x08040AA8 sub_8040AA8 | 110B | hexrays | callers(1): sub_803217C */
int __fastcall sub_8040AA8(int *a1)
{
 int v1; // r3
 int v2; // r3
 int v3; // r5
 int result; // r0
 char *v5; // r4
 v1 = ~*a1;
 if ( *((_BYTE *)a1 + 6) )
 {
  EXTI_IMR &= v1;
  dword_40010404 &= ~*a1;
  *(int *)((char *)&EXTI_IMR + *((char *)a1 + 4)) |= *a1;
  dword_40010408 &= ~*a1;
  dword_4001040C &= ~*a1;
  v2 = *((char *)a1 + 5);
  v3 = *a1;
  if ( v2 == 16 )
  {
   dword_40010408 |= v3;
   result = *a1 | dword_4001040C;
   dword_4001040C = result;
   return result;
  }
  v5 = (char *)&EXTI_IMR + v2;
  result = *(int *)((char *)&EXTI_IMR + v2) | v3;
 }
 else
 {
  v5 = (char *)&EXTI_IMR + *((char *)a1 + 4);
  result = *(_DWORD *)v5 & v1;
 }
 *(_DWORD *)v5 = result;
 return result;
}

/* @@ 0x08040B16 sub_8040B16 | 8B | hexrays | callers(1): App_EXTI0_IRQHandler */
int __fastcall sub_8040B16(int result)
{
 dword_40010414 = result;
 return result;
}

/* @@ 0x08040B28 sub_8040B28 | 36B | hexrays | callers(1): sub_8032A94 */
int __fastcall sub_8040B28(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
 int i; // r3
 int v4; // r4
 int v5; // t1
 int v6; // t1
 for ( i = 0; i < a3; ++i )
 {
  v5 = *a1++;
  v4 = v5;
  v6 = *a2++;
  if ( v4 != v6 )
   return i;
 }
 if ( a3 == i )
  ++i;
 return i;
}

/* @@ 0x08040B4C sub_8040B4C | 8B | hexrays | callers(4): sub_80410E0, sub_8041510, sub_8042D42, sub_8043A00 */
int __fastcall sub_8040B4C(int a1, int a2, unsigned __int8 a3)
{
 return sub_8040B54(a1, a2, (unsigned __int16)(a3 | (a3 << 8)) | ((unsigned __int16)(a3 | (a3 << 8)) << 16));
}

/* @@ 0x08040B54 sub_8040B54 | 94B | hexrays | callers(2): sub_803310C, sub_8040EF8 */
int __fastcall sub_8040B54(int a1, unsigned int a2, int a3)
{
 int result; // r0
 unsigned int v4; // r3
 bool v5; // cf
 int v6; // r1
 int v7; // r1
 unsigned int v8; // r1
 result = a1 + a2;
 v4 = result & 3;
 if ( (result & 3) != 0 )
 {
  v5 = a2 >= v4;
  a2 -= v4;
  if ( !v5 )
  {
   v8 = a2 + v4;
   if ( v8 )
    *(_BYTE *)--result = a3;
   if ( __CFSHL__(v8, 31) )
    *(_BYTE *)--result = a3;
   return result;
  }
  if ( (result & 1) != 0 )
   *(_BYTE *)--result = a3;
  if ( __CFSHL__(v4, 31) )
  {
   *(_WORD *)(result - 2) = a3;
   result -= 2;
  }
 }
 do
 {
  v5 = a2 >= 0x10;
  a2 -= 16;
  if ( v5 )
  {
   *(_DWORD *)(result - 16) = a3;
   *(_DWORD *)(result - 12) = a3;
   *(_DWORD *)(result - 8) = a3;
   *(_DWORD *)(result - 4) = a3;
   result -= 16;
  }
 }
 while ( a2 != 0 && v5 );
 v5 = __CFSHL__(a2, 29);
 v6 = a2 << 29;
 if ( v5 )
 {
  *(_DWORD *)(result - 8) = a3;
  *(_DWORD *)(result - 4) = a3;
  result -= 8;
 }
 if ( v6 < 0 )
 {
  *(_DWORD *)(result - 4) = a3;
  result -= 4;
 }
 v5 = __CFSHL__(v6, 2);
 v7 = 4 * v6;
 if ( v5 )
 {
  *(_WORD *)(result - 2) = a3;
  result -= 2;
 }
 if ( v7 < 0 )
  *(_BYTE *)--result = a3;
 return result;
}

/* @@ 0x08040BB4 sub_8040BB4 | 36B | hexrays | callers(3): sub_8033114, sub_8040BD8, sub_8040E68 */
int *__fastcall sub_8040BB4(int a1, int a2, int a3)
{
 *(_DWORD *)(a2 + 12) = *(_DWORD *)(a3 + 8) + *(_DWORD *)(a3 + 12);
 *(_BYTE *)(a2 + 9) = *(_BYTE *)(a3 + 20);
 *(_BYTE *)(a2 + 10) = 0;
 *(_BYTE *)(a2 + 7) = 3;
 return sub_8033356(a2, a1);
}

/* @@ 0x08040BD8 sub_8040BD8 | 74B | hexrays | callers(1): sub_8066AB6 */
int __fastcall sub_8040BD8(unsigned int a1)
{
 int v1; // r4
 int v2; // r0
 int v3; // r6
 int v4; // r5
 int v5; // r7
 int v6; // r0
 v1 = 0;
 v2 = sub_8033318(a1);
 v3 = v2;
 if ( v2 >= 0 )
 {
  v4 = (int)*(&off_8066F70 + v2);
  v5 = dword_8066F60[v2];
  sub_80333F0();
  if ( *(_BYTE *)(v4 + 6) == 16 )
  {
   sub_8040BB4((unsigned __int8)v3, v4, v5);
  }
  else
  {
   v6 = *(unsigned __int8 *)(v4 + 11);
   if ( v6 == 255 )
    v1 = -43;
   else
    *(_BYTE *)(v4 + 11) = v6 + 1;
  }
  return sub_803340E(v1);
 }
 return v3;
}

/* @@ 0x08040C28 sub_8040C28 | 4B | hexrays | callers(1): sub_8033114 */
int sub_8040C28(void)
{
 return sub_8045096();
}

/* @@ 0x08040C3C sub_8040C3C | 62B | hexrays | callers(2): sub_803340E, sub_80450E4 */
int __fastcall sub_8040C3C(int a1, int a2, int a3)
{
 int v3; // r4
 int v4; // r5
 int v5; // r6
 int v6; // r7
 int v7; // r8
 int v8; // r9
 int v9; // r10
 int v10; // r11
 int v11; // lr
 int v12; // r1
 int v14; // [sp-48h] [bp-48h] BYREF
 int v15; // [sp-44h] [bp-44h]
 int v16; // [sp-40h] [bp-40h]
 int v17; // [sp-3Ch] [bp-3Ch]
 int v18; // [sp-38h] [bp-38h]
 int v19; // [sp-34h] [bp-34h]
 int v20; // [sp-30h] [bp-30h]
 int v21; // [sp-2Ch] [bp-2Ch]
 int v22; // [sp-24h] [bp-24h]
 int v23; // [sp-20h] [bp-20h]
 int v24; // [sp-1Ch] [bp-1Ch]
 int v25; // [sp-18h] [bp-18h]
 unsigned int v26; // [sp-14h] [bp-14h]
 int v27; // [sp-10h] [bp-10h]
 unsigned int v28; // [sp-8h] [bp-8h]
 int v29; // [sp-4h] [bp-4h]
 v28 = v11 & 0xFFFFFFFE;
 v29 = 0x1000000;
 v23 = a1;
 v24 = a2;
 v25 = a3;
 v26 = v11 & 0xFFFFFFFE;
 v27 = 0x1000000;
 v22 = -7;
 v14 = v3;
 v15 = v4;
 v16 = v5;
 v17 = v6;
 v18 = v7;
 v19 = v8;
 v20 = v9;
 v21 = v10;
 v12 = (int)*(&off_8066F70 + (unsigned __int16)word_2001344A);
 *(_DWORD *)(v12 + 12) = &v14;
 byte_20013449 = -1;
 *(_BYTE *)(v12 + 7) = 0;
 return sub_8040C7A();
}

