/* @@ 0x080605D8 sub_80605D8 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80605D8(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 19;
 result = sub_8060D34(a1, a2, &unk_8060EA4, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080605F2 sub_80605F2 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80605F2(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 20;
 result = sub_8060D34(a1, a2, &unk_8060EC0, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x0806060C sub_806060C | 36B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_806060C(int result, int a2, int a3, _BYTE *a4)
{
 *a4 = 23;
 if ( !byte_2000106D )
 {
  result = sub_8060D34(result, a2, &unk_8060EDC, 2);
  if ( result != 255 )
   a4[1] = result;
 }
 return result;
}

/* @@ 0x08060630 sub_8060630 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060630(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 24;
 result = sub_8060D34(a1, a2, &unk_8060EE8, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x0806064A sub_806064A | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_806064A(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 28;
 result = sub_8060D34(a1, a2, &unk_8060F04, 4);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060664 sub_8060664 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060664(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 27;
 result = sub_8060D34(a1, a2, &unk_8060F18, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x0806067E sub_806067E | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_806067E(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 25;
 result = sub_8060D34(a1, a2, &unk_8060F34, 8);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060698 sub_8060698 | 68B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060698(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 void *v8; // r2
 *a4 = 26;
 result = sub_8060D34(a1, a2, &unk_8060F5C, 3);
 if ( result == 255 )
 {
  if ( byte_2000108F )
   v8 = &unk_8060F8C;
  else
   v8 = &unk_8060F6C;
  result = sub_8060D34(a1, a2, v8, 6);
 }
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080606DC sub_80606DC | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80606DC(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 31;
 result = sub_8060D34(a1, a2, &unk_8060F04, 4);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080606F6 sub_80606F6 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80606F6(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 32;
 result = sub_8060D34(a1, a2, &unk_8060FAC, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060710 sub_8060710 | 118B | hexrays | callers(1): sub_806011C */
int __fastcall sub_8060710(int a1, int a2, int a3, int a4)
{
 int v7; // r0
 void *v8; // r2
 bool v9; // zf
 void *v10; // r2
 v7 = sub_8060D34(a1, a2, &unk_8060D94, 5);
 if ( v7 == 255 )
 {
  if ( byte_200010A4
   || ((byte_2000107E & 1) != 0 || byte_200010E1 == 2 ? (v8 = &unk_8060DC4) : (v8 = &unk_8060DB0),
     v7 = sub_8060D34(a1, a2, v8, 4),
     v7 == 255) )
  {
   if ( byte_200010DC == 10 )
    return a4;
   v9 = byte_200010DC == 0;
   if ( byte_200010DC )
    v9 = byte_200010DC == 3;
   if ( v9 )
    v10 = &unk_8060DD8;
   else
    v10 = &unk_8060DE8;
   v7 = sub_8060D34(a1, a2, v10, 3);
  }
 }
 if ( v7 != 255 )
  *(_BYTE *)(a4 + 1) = v7;
 return a4;
}

/* @@ 0x08060786 sub_8060786 | 140B | hexrays | callers(1): sub_8060180 */
int __fastcall sub_8060786(int a1, int a2, int a3, int a4)
{
 int v7; // r0
 bool v8; // zf
 void *v9; // r2
 v7 = sub_8060D34(a1, a2, &unk_8060DF8, 4);
 if ( v7 == 255 )
 {
  if ( byte_2000107A < 0 )
  {
   v7 = sub_8060D34(a1, a2, &unk_8060E40, 7);
   if ( v7 != 255 )
    goto LABEL_16;
   if ( byte_200010DC == 10 )
    return a4;
   if ( byte_200010DC )
    v9 = &unk_8060E70;
   else
    v9 = &unk_8060E64;
  }
  else
  {
   v7 = sub_8060D34(a1, a2, &unk_8060E0C, 5);
   if ( v7 != 255 )
    goto LABEL_16;
   if ( byte_200010DC == 10 )
    return a4;
   v8 = byte_200010DC == 0;
   if ( byte_200010DC )
    v8 = byte_200010DC == 3;
   if ( v8 )
    v9 = &unk_8060E28;
   else
    v9 = &unk_8060E34;
  }
  v7 = sub_8060D34(a1, a2, v9, 2);
 }
LABEL_16:
 if ( v7 != 255 )
  *(_BYTE *)(a4 + 1) = v7;
 return a4;
}

/* @@ 0x08060814 sub_8060814 | 204B | hexrays | callers(1): sub_8060180 */
int __fastcall sub_8060814(int a1, int a2, int a3, _BYTE *a4)
{
 int v5; // r3
 int result; // r0
 int v7; // r3
 void *v8; // r2
 v5 = *(unsigned __int8 *)(a3 + 1);
 *a4 = v5;
 switch ( v5 )
 {
  case 0:
  case 3:
   result = sub_80608E0(a1, a2, a4);
   break;
  case 1:
   result = sub_8060956(a1, a2, a3, a4);
   break;
  case 2:
   result = sub_8060992(a1, a2, a3, a4);
   break;
  case 4:
   result = sub_8060932(a1, a2, a3, a4);
   break;
  case 5:
   result = sub_80609F6(a1, a2, a3, a4);
   break;
  case 6:
   v7 = 2;
   v8 = &unk_8061094;
   goto LABEL_13;
  case 7:
   result = sub_80609C6(a1, a2, a3, a4);
   break;
  case 8:
   result = sub_8060A1A(a1, a2, a3, a4);
   break;
  case 9:
   result = sub_8060B3A(a1, a2, a3, a4);
   break;
  case 10:
   result = sub_8060AAA(a1, a2, a3, a4);
   break;
  case 11:
   result = sub_8060A62(a1, a2, a3, a4);
   break;
  case 12:
   v7 = 5;
   v8 = &unk_80610A0;
LABEL_13:
   result = sub_8060D34(a1, a2, v8, v7);
   if ( result != 255 )
    a4[1] = result;
   break;
  case 13:
   result = sub_8060A3E(a1, a2, a3, a4);
   break;
  case 14:
   result = sub_8060B16(a1, a2, a3, a4);
   break;
  case 15:
   result = sub_8060A86(a1, a2, a3, a4);
   break;
  case 16:
   result = sub_8060AF2(a1, a2, a3, a4);
   break;
  case 17:
   result = sub_8060B74(a1, a2, a3, a4);
   break;
  case 18:
   result = sub_8060C04(a1, a2, a3, a4);
   break;
  case 19:
   result = sub_8060C28(a1, a2, a3, a4);
   break;
  default:
   result = 255;
   *a4 = -1;
   break;
 }
 return result;
}

/* @@ 0x080608E0 sub_80608E0 | 82B | hexrays | callers(4): sub_8060814, sub_80609C6, sub_8060B3A, sub_8060B74 */
int __fastcall sub_80608E0(int a1, int a2, int a3)
{
 int v6; // r3
 void *v7; // r2
 int result; // r0
 if ( byte_200010DC )
 {
  if ( byte_200010DC != 3 || !HIBYTE(word_200010FF) )
   goto LABEL_3;
 }
 else if ( !byte_200010F6 )
 {
LABEL_3:
  v6 = 6;
  v7 = &unk_8060FC8;
LABEL_4:
  result = sub_8060D34(a1, a2, v7, v6);
  goto LABEL_5;
 }
 result = sub_8060D34(a1, a2, &unk_8060FC8, 6);
 if ( result == 255 )
 {
  v6 = 2;
  v7 = &unk_8060FE8;
  goto LABEL_4;
 }
LABEL_5:
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060932 sub_8060932 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060932(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060956 sub_8060956 | 60B | hexrays | callers(1): sub_8060814 */
int __fastcall sub_8060956(int a1, int a2, int a3, int a4)
{
 int result; // r0
 int v8; // r3
 void *v9; // r2
 result = sub_8060D34(a1, a2, &unk_8061000, 4);
 if ( result == 255 )
 {
  if ( byte_200010F6 )
  {
   v8 = 3;
   v9 = &unk_8061048;
  }
  else
  {
   v8 = 10;
   v9 = &unk_8061014;
  }
  result = sub_8060D34(a1, a2, v9, v8);
 }
 if ( result != 255 )
  *(_BYTE *)(a4 + 1) = result;
 return result;
}

/* @@ 0x08060992 sub_8060992 | 52B | hexrays | callers(1): sub_8060814 */
int __fastcall sub_8060992(int a1, int a2, int a3, int a4)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_8061058, 9);
 if ( result == 255 )
 {
  result = (unsigned __int8)byte_200010F6;
  if ( !byte_200010F6 )
   return result;
  result = sub_8060D34(a1, a2, &unk_8061088, 2);
 }
 if ( result != 255 )
  *(_BYTE *)(a4 + 1) = result;
 return result;
}

/* @@ 0x080609C6 sub_80609C6 | 48B | hexrays | callers(11): sub_8060814, sub_8060932, sub_80609F6, sub_8060A1A, sub_8060A3E */
int __fastcall sub_80609C6(int a1, int a2, int a3, int a4)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
 if ( result == 255 )
 {
  result = *(unsigned __int8 *)(a4 + 1);
  if ( result == 255 )
   return sub_80608E0(a1, a2, a4);
 }
 else
 {
  *(_BYTE *)(a4 + 1) = result;
 }
 return result;
}

/* @@ 0x080609F6 sub_80609F6 | 36B | ghidra | callers(1): sub_8060814 */
void sub_80609F6(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060A1A sub_8060A1A | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060A1A(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060A3E sub_8060A3E | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060A3E(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060A62 sub_8060A62 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060A62(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060A86 sub_8060A86 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060A86(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060AAA sub_8060AAA | 72B | hexrays | callers(1): sub_8060814 */
int __fastcall sub_8060AAA(int a1, int a2, int a3, int a4)
{
 void *v7; // r2
 int result; // r0
 if ( byte_2000104E != 2 || byte_2000107A < 0 )
  v7 = &unk_80610BC;
 else
  v7 = &unk_80610C8;
 result = sub_8060D34(a1, a2, v7, 2);
 if ( result == 255 )
  result = sub_8060D34(a1, a2, &unk_80610D4, 2);
 if ( result != 255 )
  *(_BYTE *)(a4 + 1) = result;
 return result;
}

/* @@ 0x08060AF2 sub_8060AF2 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060AF2(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060B16 sub_8060B16 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060B16(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060B3A sub_8060B3A | 58B | hexrays | callers(1): sub_8060814 */
int __fastcall sub_8060B3A(int a1, int a2, int a3, int a4)
{
 int result; // r0
 void *v8; // r2
 sub_80608E0(a1, a2, a4);
 result = *(unsigned __int8 *)(a4 + 1);
 if ( result == 255 )
 {
  if ( byte_200010E1 )
   v8 = &unk_80610E0;
  else
   v8 = &unk_8060FF4;
  result = sub_8060D34(a1, a2, v8, 2);
  if ( result != 255 )
   *(_BYTE *)(a4 + 1) = result;
 }
 return result;
}

/* @@ 0x08060B74 sub_8060B74 | 58B | hexrays | callers(1): sub_8060814 */
int __fastcall sub_8060B74(int a1, int a2, int a3, int a4)
{
 int result; // r0
 void *v8; // r2
 sub_80608E0(a1, a2, a4);
 result = *(unsigned __int8 *)(a4 + 1);
 if ( result == 255 )
 {
  if ( byte_200010E1 == 1 )
   v8 = &unk_80610EC;
  else
   v8 = &unk_80610F8;
  result = sub_8060D34(a1, a2, v8, 2);
  if ( result != 255 )
   *(_BYTE *)(a4 + 1) = result;
 }
 return result;
}

/* @@ 0x08060C04 sub_8060C04 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060C04(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060C28 sub_8060C28 | 36B | ghidra | callers(1): sub_8060814 */
void sub_8060C28(uint param_1,uint param_2,undefined4 param_3,int param_4)
{
 undefined8 uVar1;
 uVar1 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060ff4,2);
 if ((int)uVar1 != 0xff) {
  *(char *)(param_4 + 1) = (char)uVar1;
  return;
 }
 if (*(char *)(param_4 + 1) == -1) {
  sub_80608E0(param_1,param_2,param_4);
  return;
 }
 return;
}

/* @@ 0x08060C4C sub_8060C4C | 22B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060C4C(int a1, int a2, int a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_8061104, 8);
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060C62 sub_8060C62 | 22B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060C62(int a1, int a2, int a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_806112C, 16);
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060C78 sub_8060C78 | 22B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060C78(int a1, int a2, int a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_806117C, 24);
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060C8E sub_8060C8E | 50B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060C8E(int a1, int a2, int a3, int a4)
{
 int v7; // r0
 char v8; // r7
 v7 = sub_8060D34(a1, a2, &unk_80611F4, 17);
 v8 = v7;
 if ( v7 == 111 )
 {
  *(_BYTE *)(a3 + 2) = sub_8060D34(a1, a2, &unk_806124C, 5);
LABEL_4:
  *(_BYTE *)(a3 + 1) = v8;
  return a4;
 }
 if ( v7 != 255 )
  goto LABEL_4;
 return a4;
}

/* @@ 0x08060CC0 sub_8060CC0 | 22B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060CC0(int a1, int a2, int a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_8061268, 5);
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060CD6 sub_8060CD6 | 50B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060CD6(int a1, int a2, unsigned __int8 *a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_8061284, 2);
 if ( result == 255 )
 {
  result = *a3;
  if ( result != 3 )
   return result;
  result = sub_8060D34(a1, a2, &unk_8061290, 2);
 }
 if ( result != 255 )
  a3[1] = result;
 return result;
}

/* @@ 0x08060D08 sub_8060D08 | 22B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060D08(int a1, int a2, int a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_806129C, 4);
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060D1E sub_8060D1E | 22B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060D1E(int a1, int a2, int a3)
{
 int result; // r0
 result = sub_8060D34(a1, a2, &unk_80612B0, 2);
 if ( result != 255 )
  *(_BYTE *)(a3 + 1) = result;
 return result;
}

/* @@ 0x08060D34 sub_8060D34 | 94B | hexrays | callers(55): sub_80601D4, sub_80601EE, sub_8060208, sub_806025C, sub_8060276 */
int __fastcall sub_8060D34(int a1, int a2, int *a3, int a4)
{
 int *v6; // r10
 int v7; // r6
 int i; // r7
 bool v9; // zf
 int *v11; // [sp+0h] [bp-20h] BYREF
 int v12; // [sp+4h] [bp-1Ch]
 v11 = a3;
 v12 = a4;
 v6 = a3;
 v7 = a4;
 for ( i = 255; v7; --v7 )
 {
  sub_8030688(&v11, v6, 5u);
  v9 = BYTE2(v11) == 0;
  if ( !BYTE2(v11) )
   v9 = HIBYTE(v11) == 0;
  if ( v9 )
   break;
  if ( a1 >= (unsigned int)(unsigned __int8)v11
   && a1 < BYTE2(v11) + (unsigned __int8)v11
   && a2 >= (unsigned int)BYTE1(v11)
   && a2 < HIBYTE(v11) + BYTE1(v11) )
  {
   return (unsigned __int8)v12;
  }
  v6 = (int *)((char *)v6 + 5);
 }
 return i;
}

/* @@ 0x08064390 sub_8064390 | 40B | hexrays | callers(1): sub_8066AB6 */
int sub_8064390()
{
 int v0; // r0
 int v1; // r0
 int v3; // [sp+0h] [bp-8h]
 sub_8001B6C();
 sub_8031148();
 v0 = sub_8001AF4();
 v1 = sub_80643B8(v0);
 sub_8064C00(v1);
 if ( (unsigned __int8)byte_20001E24 == 1 )
 {
  while ( 1 )
   sub_8032960();
 }
 return v3;
}

/* @@ 0x080643B8 sub_80643B8 | 116B | hexrays | callers(1): sub_8064390 */
int __fastcall sub_80643B8(int a1, int a2, int a3, int a4)
{
 sub_8064790();
 sub_80311C4();
 sub_8030E08();
 nullsub_2();
 __disable_irq();
 sub_8030688(&byte_20001E24, dword_8064828, 0x20u);
 __enable_irq();
 sub_8031886();
 sub_8031730();
 sub_80317C0();
 sub_8032514();
 sub_80325A0();
 sub_8044E0C();
 LOBYTE(word_20001F10) = 0;
 HIBYTE(word_20001F12) = 2;
 word_20001F16 = 6156;
 do
  sub_80315E4();
 while ( (unsigned __int8)word_20001F10 < 0x32u );
 LOBYTE(byte_20001E24) = sub_806442C();
 byte_20001FBA = 0;
 HIBYTE(word_20001F12) = 0;
 word_20001F16 = 0;
 return a4;
}

/* @@ 0x0806442C sub_806442C | 868B | hexrays | callers(1): sub_80643B8 */
int sub_806442C()
{
 int result; // r0
 unsigned int v1; // r2
 bool v2; // cf
 result = 0;
 if ( (byte_20001E32 & 0x80) == 0
  && (byte_20001E32 & 0x40) == 0
  && (byte_20001E32 & 0x20) == 0
  && byte_20001E33 < 0
  && (byte_20001E33 & 0x40) == 0
  && (byte_20001E33 & 0x20) == 0
  && (byte_20001E33 & 0x10) == 0
  && (byte_20001E33 & 8) == 0
  && (byte_20001E33 & 4) == 0
  && (byte_20001E33 & 2) == 0
  && (byte_20001E33 & 1) == 0
  && (byte_20001E34 & 0x80) == 0
  && (byte_20001E34 & 0x40) != 0
  && (byte_20001E34 & 0x20) == 0
  && (byte_20001E34 & 8) == 0
  && (byte_20001E34 & 4) == 0
  && (byte_20001E34 & 2) == 0 )
 {
  return 5;
 }
 if ( (byte_20001E32 & 0x80) == 0
  && (byte_20001E32 & 0x40) == 0
  && (byte_20001E32 & 0x20) == 0
  && byte_20001E33 < 0
  && (byte_20001E33 & 0x40) == 0
  && (byte_20001E33 & 0x20) == 0
  && (byte_20001E33 & 0x10) == 0
  && (byte_20001E33 & 8) == 0
  && (byte_20001E33 & 4) != 0
  && (byte_20001E33 & 2) == 0
  && (byte_20001E33 & 1) == 0
  && (byte_20001E34 & 0x80) == 0
  && (byte_20001E34 & 0x40) != 0
  && (byte_20001E34 & 0x20) == 0
  && (byte_20001E34 & 8) == 0
  && (byte_20001E34 & 4) == 0
  && (byte_20001E34 & 2) == 0 )
 {
  return 6;
 }
 if ( (byte_20001E32 & 0x80) == 0
  && (byte_20001E32 & 0x40) == 0
  && (byte_20001E32 & 0x20) == 0
  && byte_20001E33 < 0
  && (byte_20001E33 & 0x40) == 0
  && (byte_20001E33 & 0x20) == 0
  && (byte_20001E33 & 0x10) == 0
  && (byte_20001E33 & 8) == 0
  && (byte_20001E33 & 4) == 0
  && (byte_20001E33 & 2) == 0
  && (byte_20001E33 & 1) != 0
  && (byte_20001E34 & 0x80) == 0
  && (byte_20001E34 & 0x40) != 0
  && (byte_20001E34 & 0x20) == 0
  && (byte_20001E34 & 8) == 0
  && (byte_20001E34 & 4) == 0
  && (byte_20001E34 & 2) == 0 )
 {
  return 7;
 }
 if ( (byte_20001E32 & 0x80) == 0
  && (byte_20001E32 & 0x40) == 0
  && (byte_20001E32 & 0x20) == 0
  && byte_20001E33 < 0
  && (byte_20001E33 & 0x40) == 0
  && (byte_20001E33 & 0x20) == 0
  && (byte_20001E33 & 0x10) == 0
  && (byte_20001E33 & 8) != 0
  && (byte_20001E33 & 4) == 0
  && (byte_20001E33 & 2) == 0
  && (byte_20001E33 & 1) == 0
  && (byte_20001E34 & 0x80) == 0
  && (byte_20001E34 & 0x40) != 0
  && (byte_20001E34 & 0x20) == 0
  && (byte_20001E34 & 8) == 0
  && (byte_20001E34 & 4) == 0
  && (byte_20001E34 & 2) == 0 )
 {
  return 8;
 }
 v1 = (unsigned __int8)byte_20001E40 - 32;
 v2 = v1 >= 0x21;
 if ( v1 < 0x21 )
  v2 = (unsigned __int8)(byte_20001E41 + 64) >= 0x21u;
 if ( v2 )
 {
  if ( (((unsigned __int8)byte_20001E32 | (unsigned __int8)byte_20001E33) & 0x80) == 0
   && (((unsigned __int8)byte_20001E32 | (unsigned __int8)byte_20001E33) & 0x40) == 0
   && (((unsigned __int8)byte_20001E32 | (unsigned __int8)byte_20001E33) & 0x20) == 0
   && (byte_20001E33 & 0x10) != 0
   && (byte_20001E33 & 8) == 0
   && (byte_20001E33 & 4) == 0
   && (byte_20001E33 & 2) == 0
   && (byte_20001E33 & 1) == 0
   && (byte_20001E34 & 0x80) == 0
   && (byte_20001E34 & 0x40) == 0
   && (byte_20001E34 & 0x20) == 0
   && (byte_20001E34 & 8) == 0
   && (byte_20001E34 & 4) != 0
   && (byte_20001E34 & 2) == 0 )
  {
   return 4;
  }
 }
 else if ( byte_20001E32 < 0
    && (byte_20001E32 & 0x40) != 0
    && (byte_20001E32 & 0x20) == 0
    && (byte_20001E33 & 0x80) == 0
    && (byte_20001E33 & 0x40) == 0
    && (byte_20001E33 & 0x20) == 0
    && (byte_20001E33 & 0x10) == 0
    && (byte_20001E33 & 8) == 0
    && (byte_20001E33 & 4) == 0
    && (byte_20001E33 & 2) == 0
    && (byte_20001E33 & 1) == 0
    && (byte_20001E34 & 0x80) == 0
    && (byte_20001E34 & 0x40) == 0
    && (byte_20001E34 & 0x20) != 0
    && (byte_20001E34 & 8) == 0
    && (byte_20001E34 & 4) != 0
    && (byte_20001E34 & 2) == 0 )
 {
  return 1;
 }
 return result;
}

/* @@ 0x08064790 sub_8064790 | 62B | hexrays | callers(1): sub_80643B8 */
_DWORD *sub_8064790()
{
 __disable_irq();
 sub_803310C((int)byte_200017B4, 952);
 sub_8030688(byte_200017B4, dword_8064848, 0x3B8u);
 sub_8030688(dword_200013FC, (int *)byte_200017B4, 0x3B8u);
 __enable_irq();
 return sub_8030688(&dword_20001044, dword_200013FC, 0x3B8u);
}

/* @@ 0x080647CE sub_80647CE | 36B | hexrays | callers(1): sub_8066AB6 */
int sub_80647CE()
{
 int result; // r0
 int v1; // [sp+0h] [bp-28h] BYREF
 result = (unsigned __int8)byte_200017B4[0];
 if ( byte_200017B4[0] == 1 )
 {
  while ( 1 )
  {
   do
    sub_80409A8(0xAu, &v1);
   while ( v1 == 1 );
   if ( v1 != 2 )
    sub_800151A();
  }
 }
 return result;
}

/* @@ 0x080647F6 sub_80647F6 | 22B | hexrays | callers(1): sub_8066AB6 */
int sub_80647F6()
{
 int result; // r0
 result = (unsigned __int8)byte_200017B4[0];
 if ( byte_200017B4[0] == 2 )
 {
  LOBYTE(byte_20001E24) = 4;
  return sub_8030E6A(1);
 }
 return result;
}

/* @@ 0x08064824 nullsub_1 | 2B | hexrays | callers(0):  */
void nullsub_1()
{
 ;
}

/* @@ 0x08064C00 sub_8064C00 | 36B | hexrays | callers(1): sub_8064390 */
int sub_8064C00()
{
 int v0; // r2
 int v1; // r3
 int v3; // [sp+0h] [bp-8h]
 sub_8001BDC();
 sub_80328C4();
 sub_8032440();
 sub_803217C();
 byte_20001E32 = 0;
 byte_20001E33 = 0;
 byte_20001E34 = 0;
 return sub_8032918(v3, 0, v0, v1);
}

/* @@ 0x08064C28 sub_8064C28 | 380B | hexrays | callers(1): sub_8066AB6 */
int __fastcall sub_8064C28(int a1, int a2, int a3, int a4)
{
 bool v4; // zf
 char v5; // r0
 int v6; // r0
 int v7; // r1
 unsigned __int8 v8; // r0
 int v9; // r7
 int v10; // r0
 int v11; // r7
 int v12; // r0
 unsigned __int8 v13; // r0
 int v14; // r1
 int v15; // r0
 int v16; // r7
 int v17; // r0
 int v18; // r1
 int v19; // r0
 byte_20001F5C = -1;
 byte_20001F64 = 0;
 byte_20001F5D = -1;
 byte_20001F65 = 0;
 byte_20001F5E = -1;
 byte_20001F66 = 0;
 byte_20001F5F = -1;
 byte_20001F67 = 0;
 byte_20001F60 = -1;
 byte_20001F68 = 0;
 sub_8001E5C((int)&GPIOE_CRL, 1, 0);
 sub_8001E5C((int)&GPIOE_CRL, 2, 0);
 sub_8001E5C((int)&GPIOE_CRL, 128, 0);
 sub_8001E5C((int)&GPIOE_CRL, 256, 1);
 v4 = byte_20001FBA == 51;
 if ( byte_20001FBA != 51 )
  v4 = byte_20001FBA == 52;
 if ( !v4 )
  sub_8001E5C((int)&GPIOE_CRL, 512, 1);
 sub_8001E5C((int)&GPIOE_CRL, 1024, 1);
 sub_8032278();
 if ( (unsigned __int8)byte_20001E24 == 6 )
 {
  v5 = 17;
  goto LABEL_14;
 }
 if ( (unsigned __int8)byte_20001E24 >= 6u )
 {
  if ( (unsigned __int8)byte_20001E24 == 8 )
  {
   v5 = 42;
   goto LABEL_14;
  }
  if ( (unsigned __int8)byte_20001E24 < 8u )
  {
   v5 = 32;
   goto LABEL_14;
  }
 }
 v5 = 0;
LABEL_14:
 byte_20001FBA = v5;
 v6 = ((int (*)(void))sub_806533C)();
 sub_8064DA4(v6);
 do
 {
  while ( 1 )
  {
   v9 = (unsigned __int8)byte_20001FBA;
   if ( (unsigned __int8)byte_20001FBA >= 0x20u )
    break;
   do
   {
    v10 = sub_8065312();
    sub_80652EE(v10);
    LOBYTE(a4) = byte_20001F64;
    v8 = byte_20001FBA;
    v7 = (unsigned __int8)byte_20001F64 << 24;
    if ( byte_20001F64 < 0 )
    {
     v8 = byte_20001FBA + 1;
    }
    else
    {
     v7 = (unsigned __int8)byte_20001F64 << 25;
     if ( (byte_20001F64 & 0x40) != 0 && (unsigned __int8)byte_20001FBA >= 0x1Du )
      v8 = byte_20001FBA - 1;
    }
    byte_20001FBA = v8;
   }
   while ( v8 == v9 );
   sub_806533C(v8, v7);
  }
  if ( (unsigned int)(unsigned __int8)byte_20001FBA - 32 >= 0xA )
   break;
  do
  {
   v11 = (unsigned __int8)byte_20001FBA;
   do
   {
    v12 = sub_8065312();
    sub_80652EE(v12);
    LOBYTE(a4) = byte_20001F64;
    v13 = byte_20001FBA;
    v14 = (unsigned __int8)byte_20001F64 << 24;
    if ( byte_20001F64 < 0 )
    {
     v13 = byte_20001FBA + 1;
    }
    else
    {
     v14 = (unsigned __int8)byte_20001F64 << 25;
     if ( (byte_20001F64 & 0x40) != 0 )
      v13 = byte_20001FBA - 1;
    }
    byte_20001FBA = v13;
   }
   while ( v13 == v11 );
   sub_806533C(v13, v14);
  }
  while ( (unsigned int)(unsigned __int8)byte_20001FBA - 32 < 0xA );
 }
 while ( (unsigned __int8)byte_20001FBA < 0x20u );
 v15 = sub_8064E9C();
 do
 {
  sub_8064F6A(v15);
LABEL_37:
  v16 = (unsigned __int8)byte_20001FBA;
  if ( (unsigned __int8)byte_20001FBA < 0x38u )
  {
   while ( 1 )
   {
    v17 = sub_8065312();
    sub_80652EE(v17);
    LOBYTE(a4) = byte_20001F64;
    if ( byte_20001F64 < 0 )
    {
     ++byte_20001FBA;
    }
    else if ( (byte_20001F64 & 0x40) != 0 )
    {
     v19 = (unsigned __int8)byte_20001FBA-- - 1;
     sub_806533C(v19, v18);
     break;
    }
    if ( (unsigned __int8)byte_20001FBA != v16 )
    {
     sub_806533C((unsigned __int8)byte_20001FBA, v18);
     goto LABEL_37;
    }
   }
  }
  v15 = (unsigned __int8)byte_20001FBA;
 }
 while ( (unsigned __int8)byte_20001FBA < 0x38u );
 LOBYTE(byte_20001E24) = 4;
 return a4;
}

/* @@ 0x08064DA4 sub_8064DA4 | 248B | hexrays | callers(2): sub_8064C28, sub_8064F6A | strings: qa1!rb2 */
int __fastcall sub_8064DA4(int a1, unsigned int a2)
{
 int result; // r0
 unsigned __int8 *v3; // r11
 int v4; // r0
 unsigned __int8 v5[8]; // [sp+0h] [bp-38h] BYREF
 unsigned __int8 v6[48]; // [sp+8h] [bp-30h] BYREF
 for ( result = (unsigned __int8)byte_20001FBA;
    (unsigned __int8)byte_20001FBA < 0x1Cu;
    result = (unsigned __int8)byte_20001FBA )
 {
  if ( (unsigned __int8)byte_20001FBA >= 0x11u )
  {
   if ( (unsigned __int8)byte_20001FBA >= 0x12u )
   {
    if ( (unsigned __int8)byte_20001FBA >= 0x14u )
    {
     if ( (unsigned __int8)byte_20001FBA >= 0x18u )
     {
      if ( (unsigned __int8)byte_20001FBA < 0x1Cu )
       sub_8065252();
     }
     else
     {
      v3 = (unsigned __int8 *)dword_806543C[((unsigned __int8)byte_20001FBA - 20) / 2];
      do
      {
       while ( 1 )
       {
        sub_8065312();
        a2 = *v3;
        if ( ((unsigned __int8)byte_20001FBA - 20) % 2 )
         break;
        if ( a2 >= 0xFD )
         goto LABEL_25;
       }
      }
      while ( a2 >= 3 );
     }
    }
    else
    {
     sub_8065290();
    }
   }
   else
   {
    HIBYTE(word_20001F12) = 0;
    do
    {
     sub_8065312();
     if ( (byte_20001E35 & 4) == 0 )
      HIBYTE(word_20001F12) = 0;
    }
    while ( HIBYTE(word_20001F12) < 2u );
   }
  }
  else
  {
   sub_8030648(v5, 5u);
   v5[byte_8065420[(unsigned __int8)byte_20001FBA] & 0xF] = 1 << (byte_8065420[(unsigned __int8)byte_20001FBA] >> 4);
   HIBYTE(word_20001F12) = 0;
   do
   {
    sub_8065312();
    sub_8030688(v6, (int *)&byte_20001E32, 5u);
    v6[3] &= 0xF2u;
    if ( sub_80310E4(v6, v5, 5u) )
     HIBYTE(word_20001F12) = 0;
   }
   while ( HIBYTE(word_20001F12) < 2u );
  }
LABEL_25:
  v4 = (unsigned __int8)byte_20001FBA++ + 1;
  sub_806533C(v4, a2);
 }
 return result;
}

/* @@ 0x08064E9C sub_8064E9C | 206B | hexrays | callers(1): sub_8064C28 */
__int64 sub_8064E9C()
{
 int v0; // r4
 unsigned int v1; // r0
 int v2; // r2
 int v3; // r0
 int v4; // r1
 char v5; // r0
 __int64 v8; // [sp+0h] [bp-20h]
 while ( (unsigned __int8)byte_20001FBA < 0x2Du )
 {
  v0 = (unsigned __int8)byte_20001FBA;
  v1 = (unsigned __int8)byte_20001FBA - 42;
  if ( byte_20001FBA == 42 )
  {
   sub_8001E5C((int)&GPIOE_CRL, 1, 0);
   v2 = 1;
LABEL_8:
   v1 = sub_8001E5C((int)&GPIOE_CRL, 2, v2);
   goto LABEL_9;
  }
  if ( byte_20001FBA == 44 || v1 < 2 )
  {
   sub_8001E5C((int)&GPIOE_CRL, 1, 1);
   v2 = 0;
   goto LABEL_8;
  }
  do
  {
LABEL_9:
   v3 = sub_8065312(v1);
   sub_80652EE(v3);
   LOBYTE(v8) = byte_20001F64;
   if ( byte_20001F64 < 0 )
   {
    if ( byte_20001FBA == 42 )
    {
     if ( sub_8001E2E((int)&GPIOA_CRL, 256) )
      goto LABEL_25;
     v5 = byte_20001FBA + 1;
     goto LABEL_24;
    }
    if ( byte_20001FBA == 44 )
    {
     if ( !sub_8001E2E((int)&GPIOA_CRL, 256) )
      goto LABEL_25;
     v5 = byte_20001FBA + 1;
     goto LABEL_24;
    }
    if ( (unsigned int)(unsigned __int8)byte_20001FBA - 42 < 2 )
    {
     if ( sub_8001E2E((int)&GPIOA_CRL, 256) )
     {
      v5 = byte_20001FBA + 1;
LABEL_24:
      byte_20001FBA = v5;
     }
    }
   }
   else if ( (byte_20001F64 & 0x40) != 0 && (unsigned __int8)byte_20001FBA >= 0x2Bu )
   {
    v5 = byte_20001FBA - 1;
    goto LABEL_24;
   }
LABEL_25:
   v1 = (unsigned __int8)byte_20001FBA;
  }
  while ( (unsigned __int8)byte_20001FBA == v0 );
  sub_806533C((unsigned __int8)byte_20001FBA, v4);
 }
 return v8;
}

/* @@ 0x08064F6A sub_8064F6A | 744B | ghidra | callers(1): sub_8064C28 */
void sub_8064F6A(void)
{
 bool bVar1;
 uint uVar2;
 byte local_38;
 undefined4 uStack_34;
 undefined4 uStack_2c;
 sub_8001E5C(0x40011800,1,0);
 sub_8001E5C(0x40011800,2,0);
 do {
  if (0x36 < DAT_20001fba) {
   return;
  }
  sub_8001E5C(0x40011800,1,0);
  sub_8001E5C(0x40011800,2,0);
  sub_8001E5C(0x40011800,0x80,0);
  sub_8001E5C(0x40011800,0x100,1);
  if (DAT_20001fba != 0x33 && DAT_20001fba != 0x34) {
   sub_8001E5C(0x40011800,0x200,1);
  }
  sub_8001E5C(0x40011800,0x400,1);
  if (DAT_20001fba < 0x31) {
   sub_8030648(&uStack_2c,5);
   *(char *)((int)&uStack_2c + (uint)*(byte *)((uint)DAT_20001fba * 2 + 0x80653ea)) =
     (char)(1 << (uint)*(byte *)((uint)DAT_20001fba * 2 + 0x80653eb));
   DAT_20001f13 = 0;
   do {
    sub_8065312();
    sub_80652EE();
    local_38 = DAT_20001f64;
    if ((int)((uint)DAT_20001f64 << 0x18) < 0) break;
    if (((int)((uint)DAT_20001f64 << 0x19) < 0) && (DAT_20001fba != 0x2d)) goto LAB_08065042;
    sub_8030688(&uStack_34,(undefined4 *)&DAT_20001e32,5);
    uStack_34._3_1_ = uStack_34._3_1_ & 0xf2;
    uVar2 = sub_80310E4(&uStack_34,&uStack_2c,5);
    if (uVar2 != 0) {
     DAT_20001f13 = 0;
    }
   } while (DAT_20001f13 < 2);
LAB_0806507e:
   DAT_20001fba = DAT_20001fba + 1;
  }
  else {
   if (0x32 < DAT_20001fba) {
    if (DAT_20001fba < 0x34) {
     sub_8030648(&uStack_34,5);
     *(char *)((int)&uStack_34 + (uint)*(byte *)((uint)DAT_20001fba * 2 + 0x80653e6)) =
       (char)(1 << (uint)*(byte *)((uint)DAT_20001fba * 2 + 0x80653e7));
     sub_8001E5C(0x40011800,0x200,0);
     DAT_20001f13 = 0;
     do {
      sub_8065312();
      sub_80652EE();
      local_38 = DAT_20001f64;
      if ((int)((uint)DAT_20001f64 << 0x18) < 0) break;
      if ((int)((uint)DAT_20001f64 << 0x19) < 0) goto LAB_08065042;
      sub_8030688(&uStack_2c,(undefined4 *)&DAT_20001e32,5);
      uStack_2c._3_1_ = uStack_2c._3_1_ & 0xfa;
      uVar2 = sub_80310E4(&uStack_2c,&uStack_34,5);
      if (uVar2 != 0) {
       DAT_20001f13 = 0;
      }
     } while (DAT_20001f13 < 2);
    }
    else if (DAT_20001fba < 0x35) {
     DAT_20001f13 = 0;
     sub_8001E5C(0x40011800,0x100,0);
     sub_8001E5C(0x40011800,0x200,0);
     do {
      sub_8065312();
      sub_80652EE();
      local_38 = DAT_20001f64;
      if ((int)((uint)DAT_20001f64 << 0x18) < 0) break;
      if ((int)((uint)DAT_20001f64 << 0x19) < 0) goto LAB_08065042;
      if (DAT_20001e43 != 'A') {
       DAT_20001f13 = 0;
      }
     } while (DAT_20001f13 < 2);
    }
    else {
     if (0x35 < DAT_20001fba) {
      if (DAT_20001fba < 0x37) {
       if (DAT_20001fba == 0x32) {
        sub_8001E5C(0x40011800,0x80,1);
       }
       do {
        while( true ) {
         sub_8065312();
         sub_80652EE();
         local_38 = DAT_20001f64;
         if (-1 < (int)((uint)DAT_20001f64 << 0x18)) break;
         bVar1 = sub_8001E2E(0x40010800,0x800);
         if (bVar1) goto LAB_0806507e;
        }
       } while (-1 < (int)((uint)DAT_20001f64 << 0x19));
       goto LAB_08065042;
      }
      goto LAB_08065048;
     }
     sub_8030648(&uStack_2c,5);
     *(char *)((int)&uStack_2c + (uint)*(byte *)((uint)DAT_20001fba * 2 + 0x80653e6)) =
       (char)(1 << (uint)*(byte *)((uint)DAT_20001fba * 2 + 0x80653e7));
     DAT_20001f13 = 0;
     do {
      sub_8065312();
      sub_80652EE();
      local_38 = DAT_20001f64;
      if ((int)((uint)DAT_20001f64 << 0x18) < 0) break;
      if ((int)((uint)DAT_20001f64 << 0x19) < 0) goto LAB_08065042;
      sub_8030688(&uStack_34,(undefined4 *)&DAT_20001e32,5);
      uStack_34._3_1_ = uStack_34._3_1_ & 0xf2;
      uVar2 = sub_80310E4(&uStack_34,&uStack_2c,5);
      if (uVar2 != 0) {
       DAT_20001f13 = 0;
      }
     } while (DAT_20001f13 < 2);
    }
    goto LAB_0806507e;
   }
   if (DAT_20001fba == 0x32) {
    sub_8001E5C(0x40011800,0x80,1);
   }
   do {
    while( true ) {
     sub_8065312();
     sub_80652EE();
     local_38 = DAT_20001f64;
     if (-1 < (int)((uint)DAT_20001f64 << 0x18)) break;
     bVar1 = sub_8001E2E(0x40010800,0x800);
     if (bVar1) goto LAB_0806507e;
    }
   } while (-1 < (int)((uint)DAT_20001f64 << 0x19));
LAB_08065042:
   DAT_20001fba = DAT_20001fba - 1;
   DAT_20001f64 = local_38;
  }
LAB_08065048:
  sub_806533C();
 } while( true );
}

/* @@ 0x08065252 sub_8065252 | 62B | hexrays | callers(1): sub_8064DA4 */
int sub_8065252()
{
 char *v0; // r2
 int result; // r0
 char v2; // r1
 char v3; // r1
 v0 = (char *)dword_8065434[((unsigned __int8)byte_20001FBA - 24) / 2];
 result = (unsigned __int8)*v0;
 do
 {
  v2 = *v0;
  if ( ((unsigned __int8)byte_20001FBA - 24) % 2 )
   v3 = result - v2;
  else
   v3 = v2 - result;
 }
 while ( v3 < 5 );
 return result;
}

/* @@ 0x08065290 sub_8065290 | 94B | hexrays | callers(1): sub_8064DA4 */
int sub_8065290()
{
 int result; // r0
 int v1; // r1
 __int16 v2; // [sp+0h] [bp-8h]
 __int16 v3; // [sp+4h] [bp-4h]
 result = 36;
 HIBYTE(v3) = byte_20001E3B;
 LOBYTE(v3) = byte_20001E3C;
 do
 {
  HIBYTE(v2) = byte_20001E3B;
  LOBYTE(v2) = byte_20001E3C;
  if ( ((unsigned __int8)byte_20001FBA - 18) % 2 )
   v1 = v3 - v2;
  else
   v1 = v2 - v3;
 }
 while ( v1 < 36 );
 return result;
}

/* @@ 0x080652EE sub_80652EE | 36B | hexrays | callers(3): sub_8064C28, sub_8064E9C, sub_8064F6A */
char *sub_80652EE()
{
 char *result; // r0
 int *v1; // r1
 char *v2; // r2
 int v3; // r3
 char v4; // r4
 result = &byte_20001F64;
 v1 = &byte_20001E24;
 v2 = &byte_20001F5C;
 v3 = 5;
 do
 {
  v4 = *((_BYTE *)v1 + 14);
  *result++ = (*v2 ^ v4) & v4;
  *v2++ = v4;
  v1 = (int *)((char *)v1 + 1);
  --v3;
 }
 while ( v3 );
 return result;
}

/* @@ 0x08065312 sub_8065312 | 42B | hexrays | callers(4): sub_8064C28, sub_8064DA4, sub_8064E9C, sub_8064F6A */
int sub_8065312()
{
 int v0; // r0
 int v1; // r1
 int v2; // r2
 int v3; // r3
 int v4; // r0
 int v5; // r1
 int v6; // r2
 int v7; // r3
 int v9; // [sp+0h] [bp-8h]
 sub_80316FC();
 sub_80317C8();
 v0 = sub_8031738();
 v4 = sub_8031622(v0, v1, v2, v3);
 sub_8031650(v4, v5, v6, v7);
 sub_8032526();
 sub_803264A();
 byte_20001E36 &= 0xFCu;
 return v9;
}

/* @@ 0x0806533C sub_806533C | 194B | hexrays | callers(4): sub_8064C28, sub_8064DA4, sub_8064E9C, sub_8064F6A */
int sub_806533C()
{
 unsigned int v0; // r4
 int v1; // r5
 int v2; // r6
 unsigned int v3; // r0
 __int64 v4; // r0
 int v5; // r2
 int v6; // r3
 int v7; // r3
 int v9; // [sp+0h] [bp-18h]
 int v10; // [sp+4h] [bp-14h]
 v0 = 128;
 v1 = 128;
 v2 = 0;
 LOBYTE(v9) = 0;
 byte_20001FB4 = 1;
 sub_8031584();
 if ( (unsigned int)(unsigned __int8)byte_20001FBA - 28 >= 4 )
 {
  if ( (unsigned __int8)byte_20001FBA < 0x2Du )
  {
   switch ( ((unsigned __int8)byte_20001FBA - 32) % 10 )
   {
    case 4:
     v0 = 0;
     break;
    case 5:
     v0 = 255;
     break;
    case 6:
     v1 = 0;
     break;
    case 7:
     v1 = 255;
     break;
    case 8:
     LOBYTE(v9) = -16;
     break;
    case 9:
     LOBYTE(v9) = -16;
     v2 = 255;
     break;
    default:
     break;
   }
  }
 }
 else
 {
  v2 = 255;
  v3 = ((unsigned __int8)byte_20001FBA - 28) % 4;
  if ( v3 )
  {
   if ( v3 == 2 )
   {
    LOBYTE(v9) = 32;
   }
   else if ( v3 >= 2 )
   {
    if ( v3 == 3 )
     LOBYTE(v9) = 16;
   }
   else
   {
    LOBYTE(v9) = 0x80;
   }
  }
  else
  {
   LOBYTE(v9) = 64;
  }
 }
 v4 = sub_80314EE(v0);
 sub_8031154(v1, SHIDWORD(v4), v5, v6);
 sub_8001A9C(v9);
 return sub_803116A(v2, v9, v10, v7);
}

/* @@ 0x08065B5C sub_8065B5C | 576B | hexrays | callers(1): sub_804054E */
unsigned __int8 *__fastcall sub_8065B5C(int a1, int a2, int a3, unsigned int a4)
{
 int v4; // r2
 int v5; // r3
 unsigned __int8 v7[4]; // [sp+0h] [bp-40h] BYREF
 char v8; // [sp+4h] [bp-3Ch] BYREF
 char v9; // [sp+5h] [bp-3Bh] BYREF
 _BYTE v10[2]; // [sp+6h] [bp-3Ah] BYREF
 unsigned __int8 v11[4]; // [sp+8h] [bp-38h] BYREF
 char *v12; // [sp+Ch] [bp-34h]
 char v13; // [sp+10h] [bp-30h]
 char v14; // [sp+11h] [bp-2Fh]
 char v15; // [sp+12h] [bp-2Eh]
 _BYTE v16[4]; // [sp+14h] [bp-2Ch] BYREF
 _BYTE v17[4]; // [sp+18h] [bp-28h] BYREF
 _BYTE v18[5]; // [sp+1Ch] [bp-24h] BYREF
 int v19; // [sp+21h] [bp-1Fh] BYREF
 int v20; // [sp+25h] [bp-1Bh] BYREF
 v7[0] = 28;
 v7[1] = 81;
 v7[2] = -111;
 v7[3] = 29;
 sub_803AC5C(v7, 2u, 1, a4);
 v16[0] = byte_200013BE;
 v16[1] = byte_200013BF;
 v16[2] = byte_200013C0;
 v8 = byte_200013C1;
 sub_803C078(0x20u, 0x55u, 134409868, 0);
 qmemcpy(v7, "=U", 2);
 v7[2] = 18;
 v11[0] = 2;
 v13 = 3;
 v12 = v16;
 sub_8030046(v16, 3);
 v14 = 2;
 v15 = 0;
 sub_803A5D4(v7, v11, 0);
 qmemcpy(v7, "OU", 2);
 v7[2] = 5;
 v11[0] = 2;
 v13 = 1;
 v12 = &v8;
 sub_8030046(&v8, 1);
 v14 = 0;
 v15 = 0;
 sub_803A5D4(v7, v11, 0);
 v10[0] = byte_200013C2;
 v17[0] = byte_200013C3;
 v17[1] = byte_200013C4;
 v17[2] = byte_200013C5;
 v9 = byte_200013C6;
 sub_803C078(0x20u, 0x60u, 134409876, 0);
 qmemcpy(v7, "7`", 2);
 v7[2] = 6;
 v11[0] = 2;
 v13 = 1;
 v12 = v10;
 sub_8030046(v10, 1);
 v14 = 0;
 v15 = 0;
 sub_803A5D4(v7, v11, 0);
 qmemcpy(v7, "=`", 2);
 v7[2] = 18;
 v11[0] = 2;
 v13 = 3;
 v12 = v17;
 sub_8030046(v17, 3);
 v14 = 2;
 v15 = 0;
 sub_803A5D4(v7, v11, 0);
 qmemcpy(v7, "O`", 2);
 v7[2] = 5;
 v11[0] = 2;
 v13 = 1;
 v12 = &v9;
 sub_8030046(&v9, 1);
 v14 = 0;
 v15 = 0;
 sub_803A5D4(v7, v11, 0);
 v18[0] = v18[0] & 0x3F | ((unsigned __int8)byte_200013B9 >> 7 << 7) | (((byte_200013B9 & 0x40) != 0) << 6);
 v18[0] = v18[0] & 0xDF | (32 * ((byte_200013B9 & 0x20) != 0));
 v18[0] = v18[0] & 0xEF | (16 * ((byte_200013B9 & 0x10) != 0));
 v18[1] = byte_200013BA;
 v18[2] = byte_200013BB;
 v18[3] = byte_200013BC;
 v18[4] = byte_200013BD;
 sub_8030688(&v19, (int *)&byte_200013BE, 4u);
 sub_8030688(&v20, (int *)&byte_200013C2, 5u);
 qmemcpy(v7, "{hI", 3);
 return sub_803ADA8(v7, v18, v4, v5);
}

/* @@ 0x08065D9C sub_8065D9C | 192B | hexrays | callers(0):  | strings: SSB TBW; WIDE */
unsigned int __fastcall sub_8065D9C(int a1, int a2, int a3, unsigned int a4)
{
 unsigned int result; // r0
 const char *v5; // r0
 unsigned __int8 v6[4]; // [sp+0h] [bp-18h] BYREF
 unsigned __int8 v7[4]; // [sp+4h] [bp-14h] BYREF
 const char *v8; // [sp+8h] [bp-10h]
 char v9; // [sp+Ch] [bp-Ch]
 char v10; // [sp+Dh] [bp-Bh]
 char v11; // [sp+Eh] [bp-Ah]
 qmemcpy(v6, "7^\\", 3);
 v6[3] = 16;
 sub_803AC5C(v6, 0, 1, a4);
 qmemcpy(v6, ">a&", 3);
 v7[0] = 2;
 v9 = 8;
 v8 = "SSB TBW";
 v10 = 0;
 v11 = 0;
 sub_803A5D4(v6, v7, 0);
 qmemcpy(v6, "ja ", 3);
 v7[0] = 2;
 v10 = 1;
 v11 = 0;
 result = (unsigned __int8)byte_200013B9;
 if ( !byte_200013B9 )
 {
  v9 = 5;
  v5 = "WIDE";
  goto LABEL_8;
 }
 if ( byte_200013B9 == 2 )
 {
  v9 = 4;
  v5 = (const char *)&unk_8066014;
  goto LABEL_8;
 }
 if ( (unsigned __int8)byte_200013B9 < 2u )
 {
  v9 = 4;
  v5 = (const char *)&unk_8066010;
LABEL_8:
  v8 = v5;
  return sub_803A5D4(v6, v7, 0);
 }
 return result;
}

/* @@ 0x08065E5C sub_8065E5C | 242B | hexrays | callers(1): sub_804054E */
unsigned int __fastcall sub_8065E5C(int a1, int a2, int a3, unsigned int a4)
{
 unsigned __int8 v5[4]; // [sp+18h] [bp-18h] BYREF
 unsigned __int8 v6[4]; // [sp+1Ch] [bp-14h] BYREF
 char *v7; // [sp+20h] [bp-10h]
 char v8; // [sp+24h] [bp-Ch]
 char v9; // [sp+25h] [bp-Bh]
 char v10; // [sp+26h] [bp-Ah]
 qmemcpy(v5, "A^H", 3);
 v5[3] = 16;
 sub_803AC5C(v5, 0, 1, a4);
 qmemcpy(v5, "Ha", 2);
 v5[2] = 16;
 v6[0] = 2;
 v8 = 4;
 v7 = (char *)&unk_8066018;
 v9 = 0;
 v10 = 0;
 sub_803A5D4(v5, v6, 0);
 qmemcpy(v5, "[a%", 3);
 v6[0] = 2;
 v9 = 2;
 v10 = 0;
 v8 = 7;
 v7 = &byte_200013B9;
 sub_8030046(&byte_200013B9, 7);
 return sub_803A5D4(v5, v6, 0);
}

/* @@ 0x08065EEC sub_8065EEC | 98B | ghidra | callers(0):  */
void sub_8065EEC(void)
{
 char *in_r3;
 byte local_18 [8];
 undefined1 *local_10;
 undefined1 local_c;
 undefined1 local_b;
 undefined1 local_a;
 local_18[0] = 0x3e;
 local_18[1] = 0x5e;
 local_18[2] = 0x4d;
 local_18[3] = 0x10;
 sub_803AC5C((char *)local_18,0,1,in_r3);
 local_18[0] = 0x45;
 local_18[1] = 0x61;
 local_18[2] = 0x3e;
 local_18[4] = 2;
 local_c = 0xc;
 local_10 = &LAB_08066038;
 local_b = 0;
 local_a = 0;
 sub_803A5D4(local_18,local_18 + 4,'\0');
 return;
}

/* @@ 0x08065F4E sub_8065F4E | 192B | hexrays | callers(0):  */
unsigned int sub_8065F4E()
{
 int v0; // r4
 char *v1; // r4
 unsigned int v2; // r3
 bool v4; // [sp+4h] [bp-1Ch] BYREF
 unsigned __int8 v5; // [sp+8h] [bp-18h] BYREF
 char v6; // [sp+9h] [bp-17h]
 unsigned __int8 v7; // [sp+Ah] [bp-16h]
 char v8; // [sp+Bh] [bp-15h]
 char v9[4]; // [sp+Ch] [bp-14h] BYREF
 int v10; // [sp+10h] [bp-10h]
 unsigned __int8 v11; // [sp+14h] [bp-Ch]
 char v12; // [sp+15h] [bp-Bh]
 char v13; // [sp+16h] [bp-Ah]
 v0 = sub_802EFF2(0, 0x16u, (unsigned __int8)byte_200013B9);
 sub_80404A6(v9, 0, &v4);
 v1 = (char *)&unk_8066044 + 8 * v0;
 v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[4 * v4]);
 v10 = *(_DWORD *)&v1[4 * v4];
 LOBYTE(v1) = sub_802FD88((unsigned __int8)v9[0], v10, v11, 0, 0);
 v7 = (_BYTE)v1 + 17;
 v5 = (200 - (unsigned __int8)((_BYTE)v1 + 17)) / 2;
 v6 = 52;
 v8 = 24;
 sub_803AC5C(&v5, 0, 1, v2);
 v5 = (200 - v7) / 2 + 8;
 v6 = 58;
 v7 = (unsigned __int8)v1;
 v8 = 12;
 v12 = 0;
 v13 = 0;
 return sub_803A5D4(&v5, (unsigned __int8 *)v9, 0);
}

/* @@ 0x08066A70 sub_8066A70 | 44B | hexrays | callers(3): sub_8066A9C, sub_8066B96, sub_8066C2E */
int sub_8066A70()
{
 sub_800234A(
  0x40000000,
  *((_WORD *)sub_8066C8C + (unsigned __int8)byte_20013464[2 * (unsigned __int8)byte_20013466] - 9));
 return sub_8002346(0x40000000, 0);
}

/* @@ 0x08066A9C sub_8066A9C | 26B | hexrays | callers(1): App_TIM2_IRQHandler */
int sub_8066A9C()
{
 sub_80023A8(0x40000000, 1);
 sub_8066A70();
 return sub_8032DC8(1);
}

/* @@ 0x08066AB6 sub_8066AB6 | 224B | hexrays | callers(0):  */
void __noreturn sub_8066AB6()
{
 int v0; // r1
 int v1; // r2
 int v2; // r3
 int v3; // r0
 int v4; // r1
 int v5; // r2
 int v6; // r3
 int v7; // r0
 int v8; // r1
 int v9; // r2
 int v10; // r3
 int v11; // r0
 int v12; // r1
 int v13; // r2
 int v14; // r3
 char v15[4]; // [sp+0h] [bp-20h] BYREF
 _WORD v16[14]; // [sp+4h] [bp-1Ch] BYREF
 sub_8064390();
 byte_20001FB4 = 0;
 byte_20001FB5 = 0;
 byte_20001FB6 = 0;
 byte_20001FB7 = 0;
 sub_8031BA6();
 sub_80314EE((unsigned __int8)byte_2000104A);
 sub_8001CEE(1, 1);
 sub_80022AE((int)v16);
 v16[0] = 31;
 v16[2] = 152;
 sub_800203C(TIM2_CR1, (int)v16);
 v15[0] = 28;
 v15[1] = 1;
 v15[2] = 1;
 v15[3] = 1;
 sub_8033924(v15);
 sub_80022D4(0x40000000, 1, 1);
 sub_80022C0((__int16 *)TIM2_CR1, 1);
 sub_8040BD8(0xAu);
 sub_8040BD8(0xBu);
 if ( (unsigned __int8)byte_20001E24 != 4 )
 {
  if ( (unsigned __int8)byte_20001E24 < 5u )
  {
   while ( 1 )
   {
    do
    {
LABEL_5:
     v3 = sub_80315E4();
     v7 = sub_8031B00(v3, v4, v5, v6);
     sub_80323AC(v7, v8, v9, v10);
     sub_8044F64();
     sub_8031DD8();
     sub_8032526();
     sub_803264A();
     sub_8032960();
     sub_80647CE();
     v11 = sub_80647F6();
     sub_8031182(v11, v12, v13, v14);
    }
    while ( byte_20001FB6 != 1 );
    byte_20001FB6 = 0;
    byte_20001FB5 = 1;
    sub_8031584();
   }
  }
  sub_8064C28((unsigned __int8)byte_20001E24, v0, v1, v2);
 }
 sub_8030E6A(0);
 goto LABEL_5;
}

/* @@ 0x08066B96 sub_8066B96 | 152B | hexrays | callers(0):  */
void __fastcall __noreturn sub_8066B96(int a1, int a2, int a3, int a4)
{
 int v4; // r0
 int v5; // r1
 int v6; // r2
 int v7[10]; // [sp+0h] [bp-28h] BYREF
 v7[0] = a4;
 while ( 1 )
 {
  __disable_irq();
  sub_8066A70();
  dword_E000E280 = 0x10000000;
  __enable_irq();
  ((void (__fastcall *)(int))loc_8066C94)(-1);
  if ( byte_20001FB4 != 1 || (byte_20001FB4 = 0, sub_8031BA6(), (unsigned __int8)byte_20001E24 == 4) )
  {
   if ( byte_20001FB5 != 1 )
    goto LABEL_5;
  }
  else
  {
   byte_20001FB5 = 1;
  }
  if ( byte_2000104B == 1 )
  {
   byte_20001FB5 = 0;
   __disable_irq();
   v4 = byte_20001F94 & 1;
   v5 = (unsigned __int8)byte_20001FBB;
   v6 = (unsigned __int8)byte_20001FBC;
   __enable_irq();
   sub_805FE70(v4, v5, v6, (int)v7);
   __disable_irq();
   sub_8030688(&unk_20001E38, v7, 3u);
   __enable_irq();
  }
LABEL_5:
  if ( byte_20001FB7 == 1 )
  {
   byte_20001FB7 = 0;
   sub_80314EE((unsigned __int8)byte_2000104A);
  }
 }
}

/* @@ 0x08066C2E sub_8066C2E | 30B | hexrays | callers(0):  */
void __noreturn sub_8066C2E()
{
 while ( 1 )
 {
  sub_8030ABA();
  __disable_irq();
  sub_8066A70();
  dword_E000E280 = 0x10000000;
  __enable_irq();
  sub_8032DC8(1);
 }
}

/* @@ 0x08066C4C sub_8066C4C | 2B | hexrays | callers(0):  */
void __noreturn sub_8066C4C()
{
 while ( 1 )
  ;
}

/* @@ 0x08066C4E FwTrailer_Entry | 10B | hexrays | callers(1): sub_80015B8 */
int FwTrailer_Entry()
{
 SCB_VTOR = (int)&App_VectorTable;
 return sub_8033114();
}

/* @@ 0x08066C8C sub_8066C8C | 170B | hexrays | callers(1): sub_8066B96 */
int __fastcall sub_8066C8C(int a1, int a2)
{
 int v2; // r4
 int v3; // r5
 int v4; // r8
 _BYTE *v5; // r6
 v2 = a2 << 9;
 v3 = 0;
 v4 = -25;
 if ( HIBYTE(dword_20013440) != 1 && !HIBYTE(word_20013444) )
 {
  if ( (byte_8066F14[(unsigned __int16)word_2001344A] & 4) != 0 )
  {
   return -9;
  }
  else if ( v2 >= -1 )
  {
   v5 = *(&off_8066F70 + (unsigned __int16)word_2001344A);
   sub_80333F0();
   if ( v5[10] )
   {
    --v5[10];
   }
   else if ( v2 )
   {
    if ( dword_20013440 || word_20013444 )
    {
     v3 = -25;
    }
    else
    {
     sub_8033266((unsigned __int8)word_2001344A);
     v5[6] = 68;
     v5[8] = 0;
     if ( v2 != -1 )
     {
      sub_8033490(word_2001344A, (int)v5, (int *)&qword_2001344C, v2);
      v5[6] |= 0x80u;
     }
     byte_20013447 = 1;
    }
   }
   else
   {
    v3 = -50;
   }
   return sub_803340E(v3);
  }
  else
  {
   return -17;
  }
 }
 return v4;
}

/* @@ 0x08066C94 sub_8066C94 | 162B | ghidra | callers(0):  */
undefined4 sub_8066C94(int param_1)
{
 undefined4 uVar1;
 uint *puVar2;
 undefined4 uVar3;
 uVar1 = 0;
 uVar3 = 0xffffffe7;
 if ((DAT_20013443 != '\x01') && (DAT_20013445 == '\0')) {
  if ((int)((uint)(byte)(&DAT_08066f14)[DAT_2001344a] << 0x1d) < 0) {
   uVar3 = 0xfffffff7;
  }
  else if ((param_1 == -1) || (-1 < param_1)) {
   puVar2 = (uint *)(&DAT_08066f70)[DAT_2001344a];
   sub_80333F0();
   if (*(char *)((int)puVar2 + 10) == '\0') {
    if (param_1 == 0) {
     uVar1 = 0xffffffce;
    }
    else if ((_DAT_20013440 == 0) && (_DAT_20013444 == 0)) {
     sub_8033266((uint)(byte)DAT_2001344a);
     *(undefined1 *)((int)puVar2 + 6) = 0x44;
     *(undefined1 *)(puVar2 + 2) = 0;
     if (param_1 != -1) {
      sub_8033490((uint)(byte)DAT_2001344a,puVar2,&DAT_2001344c,param_1);
      *(byte *)((int)puVar2 + 6) = *(byte *)((int)puVar2 + 6) | 0x80;
     }
     DAT_20013447 = 1;
    }
    else {
     uVar1 = uVar3;
    }
   }
   else {
    *(char *)((int)puVar2 + 10) = *(char *)((int)puVar2 + 10) + -1;
   }
   uVar3 = sub_803340E(uVar1);
  }
  else {
   uVar3 = 0xffffffef;
  }
 }
 return uVar3;
}

/* @@ 0x08066D40 sub_8066D40 | 390B | hexrays | callers(1): sub_804054E | strings: MSG:; UR?:; RPT?:; SET   */
void __fastcall sub_8066D40(int a1, int a2, int a3, unsigned int a4)
{
 const char *v4; // r0
 bool v5; // zf
 unsigned __int8 v6; // [sp+8h] [bp-30h] BYREF
 char v7; // [sp+9h] [bp-2Fh]
 char v8; // [sp+Ah] [bp-2Eh]
 char v9; // [sp+Bh] [bp-2Dh]
 int v10; // [sp+Ch] [bp-2Ch] BYREF
 const char *v11; // [sp+10h] [bp-28h]
 int v12; // [sp+14h] [bp-24h]
 int v13; // [sp+18h] [bp-20h] BYREF
 void *v14; // [sp+1Ch] [bp-1Ch]
 int v15; // [sp+20h] [bp-18h]
 int v16; // [sp+24h] [bp-14h] BYREF
 void *v17; // [sp+28h] [bp-10h]
 int v18; // [sp+2Ch] [bp-Ch]
 v6 = 2;
 v7 = 91;
 v8 = -59;
 v9 = 20;
 sub_803AC5C(&v6, 2u, 1, a4);
 v6 = 7;
 v7 = 92;
 v8 = -70;
 v9 = 0;
 v10 = 4;
 v11 = 0;
 v12 = 0;
 v16 = 0;
 v17 = 0;
 v18 = 0;
 v13 = 0;
 v14 = 0;
 v15 = 0;
 switch ( (unsigned __int8)byte_200013CC >> 5 )
 {
  case 0:
   LOBYTE(v12) = 4;
   v4 = (const char *)&unk_8066EE4;
   goto LABEL_9;
  case 1:
   LOBYTE(v12) = 4;
   v4 = (const char *)&unk_8066EE8;
   goto LABEL_9;
  case 2:
   LOBYTE(v12) = 4;
   v4 = (const char *)&unk_8066EEC;
   goto LABEL_9;
  case 3:
   LOBYTE(v12) = 5;
   v11 = "MSG:";
   LOBYTE(v16) = 4;
   LOBYTE(v18) = byte_200013E1;
   v17 = &unk_200013CD;
   LOBYTE(v13) = 4;
   LOBYTE(v15) = 0;
   v14 = 0;
   break;
  case 4:
   LOBYTE(v12) = 5;
   v4 = "UR?:";
   goto LABEL_9;
  case 5:
   LOBYTE(v12) = 6;
   v4 = "RPT?:";
   goto LABEL_9;
  case 6:
   LOBYTE(v12) = 8;
   v4 = (const char *)&unk_8066F0C;
LABEL_9:
   v11 = v4;
   LOBYTE(v16) = 4;
   LOBYTE(v18) = byte_200013EF;
   v17 = &unk_200013E2;
   LOBYTE(v13) = sub_8066EC6();
   LOBYTE(v15) = byte_200013E1;
   v14 = &unk_200013CD;
   break;
  default:
   break;
 }
 v5 = v11 == 0;
 if ( v11 )
  v5 = v17 == 0;
 if ( !v5 )
 {
  sub_803A5D4(&v6, (unsigned __int8 *)&v10, 0);
  v6 = sub_802FD88((unsigned __int8)v10, (int)v11, (unsigned __int8)v12, 0, 0) + 7;
  v8 = -70 - sub_802FD88((unsigned __int8)v10, (int)v11, (unsigned __int8)v12, 0, 0);
  sub_803A6F0((int)&v6, (char *)&v16, (char *)&v13, 0, (unsigned __int8)byte_200013F0, (byte_200013CC & 0x10) == 0);
 }
}

/* @@ 0x08066EC6 sub_8066EC6 | 28B | hexrays | callers(1): sub_8066D40 */
int sub_8066EC6()
{
 if ( (byte_2000104D & 0x40) != 0 )
 {
  if ( byte_2000104D < 0 )
   return 7;
  return 4;
 }
 if ( (byte_2000104D & 0x80) == 0 )
  return 4;
 return 7;
}

/* @@ 0x08066FC0 sub_8066FC0 | 142B | hexrays | callers(0):  */
int sub_8066FC0()
{
 int result; // r0
 int v1; // r4
 int v2; // r6
 int v3; // r7
 int v4; // r2
 int v5; // r1
 int v6; // r0
 int v7; // r0
 result = HIBYTE(word_20013444);
 if ( !HIBYTE(word_20013444) )
 {
  result = HIBYTE(dword_20013440);
  if ( !HIBYTE(dword_20013440) )
  {
   v1 = (unsigned __int16)word_2001344A;
   v2 = (int)*(&off_8066F70 + (unsigned __int16)word_2001344A);
   v3 = dword_8066F60[(unsigned __int16)word_2001344A];
   sub_80333F0();
   *(_BYTE *)(v2 + 6) = 16;
   sub_8033266((unsigned __int8)v1);
   LOBYTE(dword_20013440) = 0;
   byte_20013447 = 1;
   LOBYTE(word_20013444) = 0;
   byte_20013449 = -1;
   word_2001344A = 0;
   if ( *(_BYTE *)(v2 + 11) )
   {
    --*(_BYTE *)(v2 + 11);
    v4 = v3;
    v5 = v2;
   }
   else
   {
    v6 = *(_DWORD *)(v3 + 16);
    if ( !v6 )
     return sub_8040C7A();
    *(_BYTE *)*(&off_8066F70 + v6) = 0;
    v7 = *(_DWORD *)(v3 + 16);
    v1 = (unsigned __int8)byte_20013464[2 * v7];
    if ( v1 == v7 )
     return sub_8040C7A();
    sub_8033266((unsigned __int8)byte_20013464[2 * v7]);
    v4 = dword_8066F60[v1];
    v5 = (int)*(&off_8066F70 + v1);
   }
   sub_8040E68(v1, v5, v4);
   return sub_8040C7A();
  }
 }
 return result;
}

/* @@ 0x08067128 App_NMI_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_NMI_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x0806712A App_HardFault_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_HardFault_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x0806712C App_MemManage_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_MemManage_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x0806712E App_BusFault_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_BusFault_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x08067130 App_UsageFault_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_UsageFault_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x08067132 App_DebugMon_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_DebugMon_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x08067134 App_PendSV_Handler | 2B | hexrays | callers(0):  */
void __noreturn App_PendSV_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x08067138 App_SysTick_Handler | 120B | hexrays | callers(1): App_TIM2_IRQHandler */
int (__fastcall *__fastcall App_SysTick_Handler(
    int a1,
    int a2,
    int a3,
    int a4,
    int a5))(int a1, int a2, int a3, unsigned __int8 *a4)
{
 int (__fastcall *result)(int, int, int, unsigned __int8 *); // r0
 int v12; // [sp-4h] [bp-Ch]
 unsigned int v13; // [sp-4h] [bp-Ch]
 char v14; // [sp+0h] [bp-8h]
 char v15; // [sp+0h] [bp-8h]
 sub_8040D2A(a1, a2, a3, a4, v13, v14);
 sub_8045078();
 _R2 = v12;
 _R0 = dword_2001345C;
 __asm { MSR.W   BASEPRI, R0 }
 result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(HIBYTE(word_20013444) - 1);
 _ZF = HIBYTE(word_20013444) == 1;
 --HIBYTE(word_20013444);
 if ( _ZF )
 {
  result = (int (__fastcall *)(int, int, int, unsigned __int8 *))HIBYTE(dword_20013440);
  if ( HIBYTE(dword_20013440) != 1 )
  {
   result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(unsigned __int16)word_2001344A;
   if ( word_2001344A )
   {
    result = (int (__fastcall *)(int, int, int, unsigned __int8 *))*((_DWORD *)*(&off_8066F70
                                         + (unsigned __int16)word_2001344A)
                                   + 3);
    if ( !result )
    {
     if ( (v15 & 8) == 0 )
     {
      __asm { MSR.W   BASEPRI, R2 }
      __asm { POP     {PC} }
     }
     return sub_8040DF4;
    }
   }
   if ( (v15 & 8) != 0 )
    return sub_8040DF4;
  }
 }
 __asm { MSR.W   BASEPRI, R2 }
 return result;
}

