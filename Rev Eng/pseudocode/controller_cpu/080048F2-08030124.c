/* @@ 0x080048F2 sub_80048F2 | 66B | hexrays | callers(5): sub_8004BA0, sub_8004D84, sub_8004F70, sub_80050A6, sub_802FD98 */
unsigned int __fastcall sub_80048F2(unsigned __int8 *a1)
{
 unsigned int result; // r0
 unsigned __int8 *v2; // r1
 int v3; // r2
 result = a1[1] | (*a1 << 8);
 v2 = (unsigned __int8 *)&unk_8004934;
 v3 = 103;
 while ( (v2[3] | (v2[2] << 8)) < result )
 {
  v2 += 6;
  if ( !--v3 )
   goto LABEL_6;
 }
 if ( result >= (v2[1] | (*v2 << 8)) )
 {
  LOWORD(result) = result + *((_WORD *)v2 + 2) - _byteswap_ushort(*(_WORD *)v2);
  return (unsigned __int16)result;
 }
LABEL_6:
 LOWORD(result) = -1;
 return (unsigned __int16)result;
}

/* @@ 0x08004BA0 sub_8004BA0 | 484B | hexrays | callers(19): sub_8004258, sub_8004D84, sub_802E7BC, sub_802ED60, sub_802F180 */
unsigned int __fastcall sub_8004BA0(int a1, char *a2, char a3, _BYTE *a4, unsigned __int8 a5, char a6)
{
 unsigned __int8 *v7; // r5
 unsigned __int8 v8; // r6
 char v10; // r8
 unsigned int result; // r0
 bool v12; // zf
 int v13; // r9
 int v14; // r11
 unsigned int v15; // r11
 int v16; // r0
 unsigned __int8 v17; // r2
 int v18; // r0
 int v19; // r8
 int v20; // r4
 unsigned int v21; // r9
 int v22; // r9
 int v23; // r0
 unsigned __int8 v24; // r2
 _BYTE v25[4]; // [sp+10h] [bp-38h] BYREF
 unsigned __int8 v26[4]; // [sp+14h] [bp-34h] BYREF
 int v27; // [sp+18h] [bp-30h]
 int v28; // [sp+1Ch] [bp-2Ch]
 int v29; // [sp+20h] [bp-28h]
 v7 = (unsigned __int8 *)a2;
 v8 = a3;
 v25[0] = 0;
 v29 = 0;
 v10 = 0;
 v28 = 1;
 result = (unsigned __int8)byte_2000104D << 24;
 if ( (byte_2000104D & 0x80) == 0 )
 {
  result = sub_80048B4(a2, byte_20001D90, a3);
  v8 = result;
  v7 = byte_20001D90;
 }
 if ( a1 != 6 )
 {
  v12 = a1 == 7;
  if ( a1 != 7 )
   v12 = a1 == 8;
  if ( v12 || a1 == 9 )
  {
   result = 1;
   v29 = 1;
   if ( a1 == 8 )
   {
    v10 = 1;
   }
   else
   {
    if ( a1 != 9 )
     goto LABEL_14;
    v10 = 2;
   }
   result = 2;
   v28 = 2;
  }
  while ( 1 )
  {
LABEL_14:
   if ( !v8 )
    return result;
   v13 = 0;
   if ( v29 )
   {
    v13 = sub_8030650(v7);
    if ( v13 )
    {
     a1 = 11;
     if ( v8 < 2u )
      v15 = 0xFFFF;
     else
      v15 = sub_80048F2(v7);
     sub_80055A4(v26, 11, v15, v25);
     if ( v15 == 0xFFFF )
      goto LABEL_28;
     goto LABEL_24;
    }
    a1 = 10;
   }
   v14 = sub_802EBA0(a1, *v7);
   sub_80055A4(v26, a1, v14, v25);
   if ( v14 == 255 )
    goto LABEL_28;
LABEL_24:
   if ( v27 )
   {
    LOBYTE(v16) = 0;
    v17 = a5;
    if ( (a5 & 0x80u) != 0 )
    {
     v16 = -(char)a5;
     v17 = 0;
    }
    sub_80045D4(v26, (unsigned __int8)*a4, v17, 0, 0, v16, v10, a6);
   }
LABEL_28:
   LOBYTE(result) = *a4 + v28 * (v25[0] + v26[0]);
   *a4 = result;
   result = (unsigned __int8)result;
   if ( (unsigned __int8)result >= 0xC8u )
    return result;
   if ( v13 && v8 >= 2u )
   {
    v7 += 2;
    v8 -= 2;
   }
   else
   {
    ++v7;
    --v8;
   }
  }
 }
 while ( v8 )
 {
  v18 = sub_8030664(v7);
  v19 = v18;
  if ( v18 == 2 )
  {
   v20 = 10;
  }
  else
  {
   if ( v18 == 1 )
   {
    v20 = 11;
LABEL_38:
    if ( v8 < 2u )
     v21 = 0xFFFF;
    else
     v21 = sub_80048F2(v7);
    sub_80055A4(v26, v20, v21, v25);
    if ( v21 == 0xFFFF )
     goto LABEL_49;
    goto LABEL_45;
   }
   v20 = 3;
   if ( v18 )
    goto LABEL_38;
  }
  v22 = sub_802EBA0(v20, *v7);
  sub_80055A4(v26, v20, v22, v25);
  if ( v22 == 255 )
   goto LABEL_49;
LABEL_45:
  if ( v27 )
  {
   LOBYTE(v23) = 0;
   v24 = a5;
   if ( (a5 & 0x80u) != 0 )
   {
    v23 = -(char)a5;
    v24 = 0;
   }
   sub_80045D4(v26, (unsigned __int8)*a4, v24, 0, 0, v23, 0, a6);
  }
LABEL_49:
  *a4 += v25[0] + v26[0];
  result = (unsigned __int8)*a4;
  if ( result >= 0xC8 )
   return result;
  if ( v19 == 1 && v8 >= 2u )
  {
   v7 += 2;
   v8 -= 2;
  }
  else
  {
   ++v7;
   --v8;
  }
 }
 return result;
}

/* @@ 0x08004D84 sub_8004D84 | 486B | ghidra | callers(1): sub_802F47E */
void sub_8004D84(uint param_1,byte *param_2,uint param_3,byte *param_4,byte param_5,char param_6)
{
 char cVar1;
 bool bVar2;
 short sVar3;
 int iVar4;
 byte bVar5;
 byte bVar6;
 byte bVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 char local_38 [4];
 byte local_34 [4];
 int local_30;
 undefined4 local_2c;
 int local_28;
 local_38[0] = '\0';
 local_28 = 0;
 bVar7 = 0;
 local_2c = 1;
 if (-1 < (int)((uint)DAT_2000104d << 0x18)) {
  cVar1 = sub_80048B4(param_2,&DAT_20001d90,param_3);
  param_3 = (uint)cVar1;
  param_2 = &DAT_20001d90;
 }
 if (param_1 == 6) {
  do {
   uVar8 = param_3 & 0xff;
   if (uVar8 == 0) {
    return;
   }
   iVar4 = sub_8030664(param_2);
   if (iVar4 == 2) {
    uVar10 = 10;
LAB_08004ee2:
    cVar1 = sub_802EBA0(uVar10,(uint)*param_2);
    sub_80055A4((undefined4 *)local_34,uVar10,(int)cVar1,local_38);
    if ((int)cVar1 != 0xff) goto LAB_08004f14;
   }
   else {
    if (iVar4 == 1) {
     uVar10 = 0xb;
    }
    else {
     uVar10 = 3;
     if (iVar4 == 0) goto LAB_08004ee2;
    }
    if (uVar8 < 2) {
     uVar9 = 0xffff;
    }
    else {
     sVar3 = sub_80048F2(param_2);
     uVar9 = (uint)sVar3;
    }
    sub_80055A4((undefined4 *)local_34,uVar10,uVar9,local_38);
    if (uVar9 != 0xffff) {
LAB_08004f14:
     if (local_30 != 0) {
      bVar7 = 0;
      bVar6 = param_5;
      if ((char)param_5 < '\0') {
       bVar7 = -param_5;
       bVar6 = 0;
      }
      sub_80045D4(local_34,(uint)*param_4,(uint)bVar6,0,0,bVar7,0,param_6);
     }
    }
   }
   *param_4 = local_38[0] + local_34[0] + *param_4;
   if (199 < *param_4) {
    return;
   }
   if ((iVar4 == 1) && (1 < uVar8)) {
    param_2 = param_2 + 2;
    param_3 = uVar8 - 2;
   }
   else {
    param_2 = param_2 + 1;
    param_3 = uVar8 - 1;
   }
  } while( true );
 }
 if ((param_1 == 7 || param_1 == 8) || (param_1 == 9)) {
  local_28 = 1;
  if (param_1 == 8) {
   bVar7 = 1;
  }
  else {
   if (param_1 != 9) goto LAB_08004df0;
   bVar7 = 2;
  }
  local_2c = 2;
 }
 else {
  bVar7 = 2;
 }
LAB_08004df0:
 do {
  uVar8 = param_3 & 0xff;
  if (uVar8 == 0) {
   return;
  }
  bVar2 = false;
  if (local_28 == 0) {
LAB_08004e10:
   cVar1 = sub_802EBA0(param_1,(uint)*param_2);
   sub_80055A4((undefined4 *)local_34,param_1,(int)cVar1,local_38);
   if ((int)cVar1 != 0xff) {
LAB_08004e52:
    if (local_30 != 0) {
     bVar6 = 0;
     bVar5 = param_5;
     if ((char)param_5 < '\0') {
      bVar6 = -param_5;
      bVar5 = 0;
     }
     sub_80045D4(local_34,(uint)*param_4,(uint)bVar5,0,0,bVar6,bVar7,param_6);
    }
   }
  }
  else {
   bVar2 = sub_8030650(param_2);
   if (!bVar2) {
    param_1 = 10;
    goto LAB_08004e10;
   }
   param_1 = 0xb;
   if (uVar8 < 2) {
    uVar10 = 0xffff;
   }
   else {
    sVar3 = sub_80048F2(param_2);
    uVar10 = (uint)sVar3;
   }
   sub_80055A4((undefined4 *)local_34,0xb,uVar10,local_38);
   if (uVar10 != 0xffff) goto LAB_08004e52;
  }
  bVar6 = (char)local_2c * (local_38[0] + local_34[0]) + *param_4;
  *param_4 = bVar6;
  if (199 < bVar6) {
   return;
  }
  if ((bVar2 == false) || (uVar8 < 2)) {
   param_2 = param_2 + 1;
   param_3 = uVar8 - 1;
  }
  else {
   param_2 = param_2 + 2;
   param_3 = uVar8 - 2;
  }
 } while( true );
}

/* @@ 0x08004F70 sub_8004F70 | 116B | hexrays | callers(3): sub_8036142, sub_803CA42, sub_805CF54 */
int __fastcall sub_8004F70(unsigned __int8 *a1, _BYTE *a2, int a3, int a4, char a5)
{
 unsigned int v8; // r0
 unsigned int v9; // r9
 int v10; // r8
 bool v11; // zf
 int v12; // r0
 int result; // r0
 _BYTE v14[4]; // [sp+10h] [bp-28h] BYREF
 unsigned __int8 v15[4]; // [sp+14h] [bp-24h] BYREF
 int v16; // [sp+18h] [bp-20h]
 v8 = sub_80048F2(a1);
 v9 = v8;
 if ( a4 )
  v10 = 2;
 else
  v10 = 1;
 sub_80055A4(v15, 11, v8, v14);
 v11 = v9 == 0xFFFF;
 if ( v9 != 0xFFFF )
  v11 = v16 == 0;
 if ( !v11 )
 {
  LOBYTE(v12) = 0;
  if ( a3 < 0 )
  {
   v12 = -a3;
   LOBYTE(a3) = 0;
  }
  sub_80045D4(v15, (unsigned __int8)*a2, (unsigned __int8)a3, 0, 0, v12, a4, a5);
 }
 result = (unsigned __int8)*a2 + v10 * (v14[0] + v15[0]);
 *a2 = result;
 return result;
}

/* @@ 0x08004FE4 sub_8004FE4 | 194B | ghidra | callers(1): sub_803A6F0 */
void sub_8004FE4(int *param_1,undefined4 *param_2,byte *param_3,char param_4,uint param_5,
        char param_6,byte param_7,char param_8)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 byte bVar5;
 ulonglong uVar6;
 bVar5 = *param_3;
 if ((char)param_1[1] == '\x06') {
  uVar1 = sub_8030528(*param_1,(uint)*(byte *)((int)param_1 + 5));
 }
 else {
  uVar1 = sub_802FD28(*param_1,(uint)*(byte *)((int)param_1 + 5));
 }
 sub_80050A6((uint)*(byte *)(param_1 + 1),(byte *)*param_1,uVar1,param_3,param_4,param_5,param_6,
       param_7,param_8);
 uVar2 = sub_802FD98((uint)*(byte *)(param_1 + 1),(byte *)*param_1,uVar1,param_5,0,(char *)0x0);
 uVar4 = (uint)*param_3 - (uint)bVar5;
 if (uVar2 == uVar4) {
  uVar3 = (uint)*(byte *)(param_1 + 1);
  if (uVar3 == 4) {
   uVar4 = (uint)*(byte *)(param_2 + 1);
  }
  if (uVar3 == 4 && uVar4 == 7) {
   param_4 = param_4 + '\x03';
  }
  uVar6 = sub_8005540(uVar3,(byte *)*param_1,uVar1,1);
  uVar1 = (uint)uVar6;
  if (uVar1 != 0) {
   uVar1 = uVar1 - 1;
  }
  if ((uVar1 & 0xff) < param_5) {
   bVar5 = (char)param_5 - (char)uVar1;
  }
  else {
   bVar5 = 0;
  }
  sub_80050A6((uint)*(byte *)(param_2 + 1),(byte *)*param_2,(uint)*(byte *)((int)param_2 + 5),
        param_3,param_4,(uint)bVar5,param_6,param_7 - (char)uVar2,param_8);
 }
 return;
}

/* @@ 0x080050A6 sub_80050A6 | 880B | hexrays | callers(2): sub_8004FE4, sub_803A65E */
int __fastcall sub_80050A6(
    int a1,
    char *a2,
    unsigned int a3,
    unsigned __int8 *a4,
    char a5,
    unsigned int a6,
    unsigned __int8 a7,
    unsigned __int8 a8,
    char a9)
{
 char *v10; // r4
 unsigned int v11; // r5
 int v12; // r8
 int result; // r0
 bool v14; // zf
 char *v15; // r9
 int v16; // r10
 unsigned int v17; // r11
 unsigned __int8 *v18; // r4
 unsigned __int8 v19; // r5
 int v20; // r6
 int v21; // r9
 int v22; // r11
 int v23; // r2
 bool v24; // zf
 unsigned int v25; // r11
 unsigned int v26; // r10
 int v27; // r11
 unsigned int v28; // r1
 int v29; // r0
 bool v30; // zf
 char *v31; // r8
 int v32; // r7
 unsigned int v33; // r9
 unsigned __int8 *v34; // r4
 unsigned __int8 v35; // r5
 unsigned __int8 v36; // r6
 int v37; // r9
 int v38; // r0
 int v39; // r8
 int v40; // r7
 unsigned int v41; // r11
 int v42; // r11
 int v43; // r2
 bool v44; // zf
 int v45; // r7
 int v46; // r11
 unsigned int v47; // r1
 int v48; // r0
 bool v49; // zf
 char v50; // [sp+10h] [bp-40h] BYREF
 char v51; // [sp+11h] [bp-3Fh]
 unsigned __int8 v52; // [sp+12h] [bp-3Eh]
 unsigned __int8 v53; // [sp+13h] [bp-3Dh]
 unsigned __int8 v54[4]; // [sp+14h] [bp-3Ch] BYREF
 int v55; // [sp+18h] [bp-38h]
 int v56; // [sp+1Ch] [bp-34h]
 int v57; // [sp+20h] [bp-30h]
 int v58; // [sp+24h] [bp-2Ch]
 _BYTE *v59; // [sp+28h] [bp-28h]
 v59 = a4;
 v10 = a2;
 v11 = a3;
 v50 = 0;
 v57 = *a4;
 v58 = 0;
 v52 = 0;
 v12 = 0;
 v51 = 0;
 v56 = 1;
 result = (unsigned __int8)byte_2000104D << 24;
 if ( (byte_2000104D & 0x80) == 0 )
 {
  result = sub_80048B4(a2, byte_20001D90, a3);
  v11 = result;
  v10 = byte_20001D90;
 }
 if ( a1 == 6 )
 {
  if ( a6 >= v11 )
   return result;
  v31 = v10;
  v32 = 0;
  if ( a6 )
  {
   v33 = a6;
LABEL_59:
   result = sub_8030664(v31);
   if ( result == 1 )
    v32 = 1;
   while ( 1 )
   {
    ++v31;
    if ( !--v33 )
     break;
    if ( !v32 )
     goto LABEL_59;
    v32 = 0;
   }
   if ( v32 )
   {
    v34 = (unsigned __int8 *)&v10[a6 - 1];
    v35 = v11 - a6 + 1;
    result = 1;
    v51 = 1;
    goto LABEL_67;
   }
  }
  v34 = (unsigned __int8 *)&v10[a6];
  v35 = v11 - a6;
  while ( 1 )
  {
LABEL_67:
   if ( !v35 )
    return result;
   v52 = 0;
   v36 = 0;
   v37 = 0;
   v38 = sub_8030664(v34);
   v39 = v38;
   if ( v38 == 2 )
    break;
   if ( v38 == 1 )
   {
    v40 = 11;
   }
   else
   {
    v40 = 3;
    if ( !v38 )
     goto LABEL_75;
   }
   if ( v35 < 2u )
    v41 = 0xFFFF;
   else
    v41 = sub_80048F2(v34);
   sub_80055A4(v54, v40, v41, &v50);
   v44 = v41 == 0xFFFF;
LABEL_78:
   if ( !v44 && v55 )
    v37 = 1;
   v45 = v54[0];
   if ( v51 )
   {
    v45 = v54[0] >> 1;
    v52 = v54[0] >> 1;
    v51 = 0;
   }
   v46 = a8 + v57;
   v47 = (unsigned __int8)*v59;
   LOBYTE(v48) = v45 + v47;
   if ( v46 < (int)(v45 + v47) )
   {
    result = a7;
    if ( !a7 )
     return result;
    v43 = a8;
    LOBYTE(v48) = a8 + v57 - v47;
    LOBYTE(v45) = v48;
    v36 = v48;
   }
   v49 = v37 == 0;
   if ( v37 )
   {
    LOBYTE(v48) = 0;
    v43 = a5;
    v49 = v55 == 0;
   }
   if ( !v49 )
   {
    if ( v43 < 0 )
    {
     v48 = -v43;
     LOBYTE(v43) = 0;
    }
    sub_80045D4(v54, v47, (unsigned __int8)v43, v52, v36, v48, 0, a9);
   }
   *v59 += v50 + v45;
   result = (unsigned __int8)*v59;
   if ( result >= v46 || (unsigned int)result >= 0xC8 )
    return result;
   if ( v39 == 1 && v35 >= 2u )
   {
    v34 += 2;
    v35 -= 2;
   }
   else
   {
    ++v34;
    --v35;
   }
  }
  v40 = 10;
LABEL_75:
  v42 = sub_802EBA0(v40, *v34);
  sub_80055A4(v54, v40, v42, &v50);
  v44 = v42 == 255;
  goto LABEL_78;
 }
 if ( a6 < v11 )
 {
  v14 = a1 == 7;
  if ( a1 != 7 )
   v14 = a1 == 8;
  if ( v14 || a1 == 9 )
  {
   v15 = v10;
   v16 = 0;
   result = 1;
   v58 = 1;
   if ( a1 != 7 )
   {
    result = 2;
    v56 = 2;
    if ( a1 == 8 )
     result = 1;
    v52 = result;
   }
   if ( a6 )
   {
    v17 = a6;
LABEL_16:
    result = sub_8030650(v15);
    v12 = result;
    if ( result )
     v16 = 1;
    while ( 1 )
    {
     ++v15;
     if ( !--v17 )
      break;
     if ( !v16 )
      goto LABEL_16;
     v16 = 0;
    }
    if ( v16 )
    {
     v18 = (unsigned __int8 *)&v10[a6 - 1];
     v19 = v11 - a6 + 1;
     result = 1;
     v51 = 1;
     goto LABEL_24;
    }
   }
  }
  v18 = (unsigned __int8 *)&v10[a6];
  v19 = v11 - a6;
LABEL_24:
  while ( v19 )
  {
   v53 = 0;
   LOBYTE(v20) = 0;
   v21 = 0;
   if ( v58 )
   {
    v12 = sub_8030650(v18);
    if ( v12 )
     a1 = 11;
    else
     a1 = 10;
    v50 *= (_BYTE)v56;
   }
   if ( v12 )
   {
    if ( v19 < 2u )
     v25 = 0xFFFF;
    else
     v25 = sub_80048F2(v18);
    sub_80055A4(v54, a1, v25, &v50);
    v24 = v25 == 0xFFFF;
   }
   else
   {
    v22 = sub_802EBA0(a1, *v18);
    sub_80055A4(v54, a1, v22, &v50);
    v24 = v22 == 255;
   }
   if ( !v24 && v55 )
    v21 = 1;
   v26 = (unsigned __int8)(v54[0] * v56);
   if ( v51 )
   {
    v53 = v54[0] >> 1;
    v26 >>= 1;
    v51 = 0;
   }
   v27 = a8 + v57;
   v28 = (unsigned __int8)*v59;
   LOBYTE(v29) = v26 + v28;
   if ( v27 < (int)(v26 + v28) )
   {
    result = a7;
    if ( !a7 )
     return result;
    LOBYTE(v29) = a8 + v57 - v28;
    LOBYTE(v26) = v29;
    v23 = v56;
    v20 = (unsigned __int8)v29 / v56;
   }
   v30 = v21 == 0;
   if ( v21 )
   {
    LOBYTE(v29) = 0;
    v23 = a5;
    v30 = v55 == 0;
   }
   if ( !v30 )
   {
    if ( v23 < 0 )
    {
     v29 = -v23;
     LOBYTE(v23) = 0;
    }
    sub_80045D4(v54, v28, (unsigned __int8)v23, v53, v20, v29, v52, a9);
   }
   *v59 += v50 + v26;
   result = (unsigned __int8)*v59;
   if ( result >= v27 || (unsigned int)result >= 0xC8 )
    break;
   if ( v12 && v19 >= 2u )
   {
    v18 += 2;
    v19 -= 2;
   }
   else
   {
    ++v18;
    --v19;
   }
  }
 }
 return result;
}

/* @@ 0x08005416 sub_8005416 | 128B | ghidra | callers(1): sub_803E4F4 */
void sub_8005416(uint param_1,byte *param_2,uint param_3,uint param_4,uint param_5,int param_6,
        undefined1 *param_7,undefined4 param_8)
{
 uint uVar1;
 byte bVar2;
 bool bVar3;
 ulonglong uVar4;
 if ((&DAT_20001ddc)[param_6 * 2] == -1) {
  uVar4 = sub_8005540(param_1,param_2,param_3,param_4);
  (&DAT_20001ddc)[param_6 * 2] = (char)uVar4;
 }
 if (param_1 == 6) {
  uVar1 = sub_8030528((int)param_2,param_3);
 }
 else {
  uVar1 = sub_802FD28((int)param_2,param_3);
 }
 if (param_5 == 0) {
  bVar2 = 0;
 }
 else {
  bVar2 = (char)param_5 - 1;
 }
 if ((&DAT_20001ddd)[param_6 * 2] != '\0') {
  uVar1 = sub_802FD98(param_1,param_2,uVar1,(uint)bVar2,0,(char *)0x0);
  if (uVar1 <= (param_4 & 0xff)) {
   (&DAT_20001ddd)[param_6 * 2] = 0;
  }
 }
 bVar3 = param_5 < (byte)(&DAT_20001ddc)[param_6 * 2];
 if (!bVar3) {
  param_5 = 0;
 }
 *param_7 = (char)param_5;
 *(bool *)param_8 = bVar3;
 return;
}

/* @@ 0x08005496 sub_8005496 | 170B | hexrays | callers(3): sub_8005416, sub_802E524, sub_803E570 */
int __fastcall sub_8005496(_DWORD *a1, int a2, int a3, unsigned __int8 a4, int a5, _BYTE *a6, char *a7)
{
 int v9; // r8
 int v10; // r0
 int v11; // r4
 int v12; // r0
 int result; // r0
 char v14; // r1
 if ( byte_20001DDC[2 * a5] == 255 )
 {
  v9 = sub_8005540(*((unsigned __int8 *)a1 + 4));
  if ( v9 )
  {
   v12 = sub_8005540(*(unsigned __int8 *)(a2 + 4));
   if ( v12 )
    LOBYTE(v9) = v9 + v12 - 1;
  }
  else
  {
   v10 = sub_802FD28(*a1, *((unsigned __int8 *)a1 + 5));
   sub_802FD98(*((unsigned __int8 *)a1 + 4), *a1, v10, 0, 0, 0);
   v11 = sub_8005540(*(unsigned __int8 *)(a2 + 4));
   if ( v11 )
    LOBYTE(v9) = v11 - 1 + sub_8005540(*((unsigned __int8 *)a1 + 4));
  }
  byte_20001DDC[2 * a5] = v9;
 }
 result = a4;
 if ( a4 >= (unsigned int)byte_20001DDC[2 * a5] )
 {
  result = 0;
  v14 = 0;
 }
 else
 {
  v14 = 1;
 }
 *a6 = result;
 *a7 = v14;
 return result;
}

/* @@ 0x08005540 sub_8005540 | 86B | hexrays | callers(3): sub_8004FE4, sub_8005416, sub_8005496 */
int __fastcall sub_8005540(int a1, char *a2, unsigned int a3, unsigned int a4)
{
 char *v5; // r8
 int v6; // r0
 unsigned __int8 v8; // r7
 int v9; // r0
 char v10; // r5
 v5 = a2;
 v6 = a3;
 v8 = 0;
 if ( (byte_2000104D & 0x80) == 0 )
 {
  v6 = sub_80048B4(a2, byte_20001D90, a3);
  v5 = byte_20001D90;
 }
 if ( a4 )
 {
  if ( a1 == 6 )
   v9 = sub_8030528(v5, v6);
  else
   v9 = sub_802FD28(v5, v6);
  v10 = v9;
  if ( v9 && a4 < sub_802FD98(a1, v5, v9, 0, 0, 0) )
   return (unsigned __int8)(v10 + 1);
 }
 return v8;
}

/* @@ 0x080055A4 sub_80055A4 | 98B | hexrays | callers(5): sub_8004BA0, sub_8004D84, sub_8004F70, sub_80050A6, sub_802FD98 */
int __fastcall sub_80055A4(int result, unsigned int a2, unsigned int a3, _BYTE *a4)
{
 char *v4; // r1
 int v5; // r3
 int v6; // r4
 char *v7; // r1
 if ( a2 >= 0xC )
  a2 = 4;
 v4 = (char *)&unk_8005608 + 8 * a2;
 *a4 = v4[6];
 v5 = *(_DWORD *)v4;
 if ( !*(_DWORD *)v4 )
 {
  *(_BYTE *)result = 12;
  *(_BYTE *)(result + 1) = 2;
  if ( a3 < 0x1B29 )
   v7 = (char *)&unk_8005668 + 24 * a3;
  else
   v7 = 0;
  goto LABEL_12;
 }
 v6 = 0;
 if ( a3 >= *((unsigned __int16 *)v4 + 2) || !*(_DWORD *)(v5 + 8 * a3 + 4) )
 {
  a3 = 0;
  v6 = 1;
 }
 *(_QWORD *)result = *(_QWORD *)(v5 + 8 * a3);
 if ( v6 )
 {
  v7 = 0;
LABEL_12:
  *(_DWORD *)(result + 4) = v7;
 }
 return result;
}

/* @@ 0x0802E240 sub_802E240 | 130B | hexrays | callers(1): sub_803AF92 */
unsigned int __fastcall sub_802E240(unsigned int result)
{
 bool v1; // zf
 bool v2; // zf
 bool v3; // zf
 bool v4; // zf
 bool v5; // zf
 bool v6; // zf
 bool v7; // zf
 if ( result >= 0xA )
 {
  if ( (unsigned __int8)(result - 48) >= 0xAu )
  {
   switch ( result )
   {
    case '.':
     return 10;
    case '+':
     return 11;
    case '-':
     return 12;
    default:
     v1 = result == 65;
     if ( result != 65 )
      v1 = result == 97;
     if ( v1 )
     {
      return 13;
     }
     else
     {
      v2 = result == 66;
      if ( result != 66 )
       v2 = result == 98;
      if ( v2 )
      {
       return 14;
      }
      else
      {
       v3 = result == 67;
       if ( result != 67 )
        v3 = result == 99;
       if ( v3 )
       {
        return 15;
       }
       else
       {
        v4 = result == 68;
        if ( result != 68 )
         v4 = result == 100;
        if ( v4 )
        {
         return 16;
        }
        else
        {
         v5 = result == 69;
         if ( result != 69 )
          v5 = result == 101;
         if ( v5 )
         {
          return 17;
         }
         else
         {
          v6 = result == 77;
          if ( result != 77 )
           v6 = result == 109;
          if ( v6 )
          {
           return 18;
          }
          else
          {
           v7 = result == 75;
           if ( result != 75 )
            v7 = result == 107;
           if ( v7 )
            return 19;
           else
            return 255;
          }
         }
        }
       }
      }
     }
   }
  }
  else
  {
   return (unsigned __int8)(result - 48);
  }
 }
 return result;
}

/* @@ 0x0802E2C4 sub_802E2C4 | 180B | hexrays | callers(2): sub_8041510, sub_8042D42 | strings: (Sun); (Mon); (Tue); (Wed); (Thu); (Fri); (Sat) */
__int64 __fastcall sub_802E2C4(int a1, int a2, __int64 a3)
{
 int v5; // r4
 int v6; // r5
 int *v7; // r0
 const char *v8; // r1
 _QWORD v10[3]; // [sp+0h] [bp-18h] BYREF
 v10[0] = a3;
 v5 = a3;
 sub_8030648(v10, 5);
 if ( a1 == 7 )
 {
  v6 = 4;
  switch ( a2 )
  {
   case 1:
    v7 = &dword_802E378;
    goto LABEL_10;
   case 2:
    v7 = &dword_802E380;
    goto LABEL_10;
   case 3:
    v7 = &dword_802E388;
    goto LABEL_10;
   case 4:
    v7 = &dword_802E390;
    goto LABEL_10;
   case 5:
    v7 = &dword_802E398;
    goto LABEL_10;
   case 6:
    v7 = &dword_802E3A0;
    goto LABEL_10;
   case 7:
    v7 = &dword_802E3A8;
LABEL_10:
    LODWORD(v10[0]) = *v7;
    break;
   default:
    break;
  }
 }
 else
 {
  v6 = 5;
  switch ( a2 )
  {
   case 1:
    v8 = "(Sun)";
    goto LABEL_19;
   case 2:
    v8 = "(Mon)";
    goto LABEL_19;
   case 3:
    v8 = "(Tue)";
    goto LABEL_19;
   case 4:
    v8 = "(Wed)";
    goto LABEL_19;
   case 5:
    v8 = "(Thu)";
    goto LABEL_19;
   case 6:
    v8 = "(Fri)";
    goto LABEL_19;
   case 7:
    v8 = "(Sat)";
LABEL_19:
    ((void (__fastcall *)(_QWORD *, const char *, int))loc_80306A8)(v10, v8, 5);
    break;
   default:
    break;
  }
 }
 sub_8030688(v5, v10, v6);
 return v10[0];
}

/* @@ 0x0802E3E8 sub_802E3E8 | 154B | ghidra | callers(3): sub_802F270, sub_803B1EC, sub_8058200 */
void sub_802E3E8(int param_1,uint param_2,uint param_3)
{
 int iVar1;
 iVar1 = 0x11;
 if (param_1 == 0x2b) {
  iVar1 = 0xb;
 }
 else if (param_1 == 0x2d) {
  iVar1 = 0xc;
 }
 else if (param_1 == 0x2e) {
  iVar1 = 10;
 }
 else if (param_1 == 0x30) {
  iVar1 = 0;
 }
 else if (param_1 == 0x31) {
  iVar1 = 1;
 }
 else if (param_1 == 0x32) {
  iVar1 = 2;
 }
 else if (param_1 == 0x33) {
  iVar1 = 3;
 }
 else if (param_1 == 0x34) {
  iVar1 = 4;
 }
 else if (param_1 == 0x35) {
  iVar1 = 5;
 }
 else if (param_1 == 0x36) {
  iVar1 = 6;
 }
 else if (param_1 == 0x37) {
  iVar1 = 7;
 }
 else if (param_1 == 0x38) {
  iVar1 = 8;
 }
 else if (param_1 == 0x39) {
  iVar1 = 9;
 }
 else if (param_1 == 0x41) {
  iVar1 = 0xd;
 }
 else if (param_1 == 0x42) {
  iVar1 = 0xe;
 }
 else if (param_1 == 0x43) {
  iVar1 = 0xf;
 }
 else if (param_1 == 0x4d) {
  iVar1 = 0x13;
 }
 else if (param_1 == 0x6b) {
  iVar1 = 0x12;
 }
 sub_8004596(&UNK_0802e484 + iVar1 * 8,param_2,param_3,0);
 return;
}

/* @@ 0x0802E524 sub_802E524 | 478B | ghidra | callers(1): sub_8041A7A */
void sub_802E524(uint param_1,uint param_2,uint param_3,char param_4,int param_5,int param_6)
{
 bool bVar1;
 bool bVar2;
 byte *pbVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 byte bVar9;
 uint local_30;
 if (0x10 < param_3) {
  param_3 = 0x10;
 }
 bVar2 = true;
 bVar1 = true;
 local_30 = 0;
 uVar7 = 1;
 uVar8 = 2;
 uVar6 = 3;
 bVar9 = 0;
 if (param_4 == '\x01') {
  if (param_5 != 0) {
LAB_0802e5c8:
   bVar9 = 0;
   if (param_3 == 0) {
    bVar1 = false;
    if (param_4 == '\x03') goto LAB_0802e5ec;
   }
   else if (param_4 == '\x03') {
    param_3 = param_3 + 7 & 0xff;
    if (0xf < param_3) {
     param_3 = param_3 - 0x10;
    }
LAB_0802e5ec:
    uVar7 = 3;
    uVar8 = 0;
    uVar6 = 1;
    bVar9 = 2;
   }
   else {
    param_3 = param_3 - 1;
   }
   uVar5 = param_3;
   bVar2 = true;
   if (param_6 != 0) {
    uVar5 = 0x10;
   }
   goto LAB_0802e602;
  }
  uVar5 = 0;
  bVar1 = param_3 != 0;
  if (bVar1) {
   iVar4 = (int)((param_3 - 1) + ((uint)((int)(param_3 - 1) >> 1) >> 0x1e)) >> 2;
   local_30 = (param_3 - 1) + iVar4 * -4 & 0xff;
   iVar4 = iVar4 + 1;
   uVar7 = iVar4 + ((int)(iVar4 + ((uint)(iVar4 >> 1) >> 0x1e)) >> 2) * -4 & 0xff;
   uVar8 = uVar7 + 1 + ((int)(uVar7 + 1) >> 2) * -4 & 0xff;
   uVar6 = uVar8 + 1 + ((int)(uVar8 + 1) >> 2) * -4 & 0xff;
   bVar9 = (char)(uVar6 + 1) + (char)((int)(uVar6 + 1) >> 2) * -4;
  }
  if (param_6 != 0) {
   uVar5 = 0x10;
  }
 }
 else {
  if (param_4 != '\0') goto LAB_0802e5c8;
  bVar2 = false;
  bVar1 = false;
  uVar5 = param_3;
LAB_0802e602:
  if (param_5 != 0) {
   sub_8004596(&DAT_0802e724,param_1,param_2,0);
   if (bVar1) {
    sub_8004596(&UNK_0802e72c + (uVar5 & 0xff) * 8,param_1,param_2,0);
   }
   if (!bVar2) {
    return;
   }
   bVar9 = (char)param_1 + 4;
   if (param_4 != '\x02') {
    param_2 = param_2 + 10;
   }
   sub_803005E((uint)bVar9,param_2 & 0xff,7,3);
   uVar6 = (uint)bVar9;
   pbVar3 = &UNK_0802e7b4;
   goto LAB_0802f0f0;
  }
 }
 sub_8004596(&UNK_0802e9ec + local_30 * 8,param_1,param_2,0);
 if (bVar1) {
  sub_8004596(&UNK_0802ea0c + (uVar5 & 0xff) * 8,param_1,param_2,0);
 }
 if (!bVar2) {
  return;
 }
 iVar4 = local_30 * 8;
 sub_8004596(&DAT_0802eab4 + uVar7 * 8,(byte)(&UNK_0802e704)[local_30 * 8] + param_1 & 0xff,
       (byte)(&UNK_0802e705)[iVar4] + param_2 & 0xff,0);
 sub_8004596(&DAT_0802eab4 + uVar8 * 8,(byte)(&UNK_0802e706)[iVar4] + param_1 & 0xff,
       (byte)(&UNK_0802e707)[iVar4] + param_2 & 0xff,0);
 sub_8004596(&DAT_0802eab4 + uVar6 * 8,(byte)(&UNK_0802e708)[iVar4] + param_1 & 0xff,
       (byte)(&UNK_0802e709)[iVar4] + param_2 & 0xff,0);
 param_2 = (byte)(&UNK_0802e70b)[iVar4] + param_2;
 uVar6 = (byte)(&UNK_0802e70a)[iVar4] + param_1 & 0xff;
 pbVar3 = &DAT_0802eab4 + (uint)bVar9 * 8;
LAB_0802f0f0:
 sub_8004596(pbVar3,uVar6,param_2 & 0xff,0);
 return;
}

/* @@ 0x0802E7BC sub_802E7BC | 526B | ghidra | callers(6): sub_8036142, sub_803EEA4, sub_803F45C, sub_803F890, sub_803FD7C */
void sub_802E7BC(uint param_1,uint param_2,uint param_3,int param_4,int param_5,int param_6)
{
 int iVar1;
 byte bVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 bool bVar8;
 bVar2 = (byte)param_3;
 if (0x10 < param_3) {
  bVar2 = 0x10;
  param_3 = 0x10;
 }
 iVar3 = 1;
 iVar4 = 2;
 iVar5 = 3;
 iVar6 = 0;
 if ((param_4 == 2 || param_4 == 6) || (param_4 == 10 || param_4 == 0xe)) {
  iVar7 = 3;
  if (param_4 == 2) {
LAB_0802e85e:
   iVar3 = 0;
   iVar4 = 1;
   iVar5 = 2;
   iVar6 = 3;
   goto LAB_0802e90a;
  }
  if (param_4 != 6) {
   if (param_4 != 10) {
    bVar8 = param_4 == 0xe;
LAB_0802e844:
    if (!bVar8) goto LAB_0802e90a;
LAB_0802e8a2:
    iVar3 = 1;
    iVar4 = 2;
    iVar5 = 3;
    iVar6 = 0;
    goto LAB_0802e90a;
   }
LAB_0802e88c:
   iVar3 = 2;
   iVar4 = 3;
   iVar5 = 0;
   iVar6 = 1;
   goto LAB_0802e90a;
  }
 }
 else if ((param_4 == 3 || param_4 == 7) || (param_4 == 0xb || param_4 == 0xf)) {
  iVar7 = 2;
  if (param_4 == 3) goto LAB_0802e85e;
  if (param_4 != 7) {
   if (param_4 != 0xb) {
    bVar8 = param_4 == 0xf;
    goto LAB_0802e844;
   }
   goto LAB_0802e88c;
  }
 }
 else {
  if ((param_4 != 4 && param_4 != 8) && (param_4 != 0xc && param_4 != 0x10)) {
   iVar7 = 0;
   if (param_4 == 1) {
    iVar3 = 1;
    iVar4 = 2;
    iVar5 = 3;
    iVar6 = 0;
   }
   else if (param_4 == 5) {
    iVar3 = 0;
    iVar4 = 1;
    iVar5 = 2;
    iVar6 = 3;
   }
   else if (param_4 == 9) {
    iVar3 = 3;
    iVar4 = 0;
    iVar5 = 1;
    iVar6 = 2;
   }
   else if (param_4 == 0xd) {
    iVar3 = 2;
    iVar4 = 3;
    iVar5 = 0;
    iVar6 = 1;
   }
   goto LAB_0802e90a;
  }
  iVar7 = 1;
  if (param_4 == 4) goto LAB_0802e85e;
  if (param_4 != 8) {
   if (param_4 == 0xc) goto LAB_0802e88c;
   if (param_4 != 0x10) goto LAB_0802e90a;
   goto LAB_0802e8a2;
  }
 }
 iVar3 = 3;
 iVar4 = 0;
 iVar5 = 1;
 iVar6 = 2;
LAB_0802e90a:
 if (param_3 != 0) {
  bVar2 = (char)param_3 - 1;
 }
 if (param_6 != 0) {
  bVar2 = 0x10;
 }
 sub_8004596(&UNK_0802e9ec + iVar7 * 8,param_1,param_2,0);
 if (param_5 != 0 && param_3 != 0) {
  sub_8004596(&UNK_0802ea0c + (uint)bVar2 * 8,param_1,param_2,0);
 }
 if (param_5 != 0) {
  iVar1 = iVar7 * 8;
  sub_8004596(&DAT_0802eab4 + iVar3 * 8,(byte)(&UNK_0802ea94)[iVar7 * 8] + param_1 & 0xff,
        (byte)(&UNK_0802ea95)[iVar1] + param_2 & 0xff,0);
  sub_8004596(&DAT_0802eab4 + iVar4 * 8,(byte)(&UNK_0802ea96)[iVar1] + param_1 & 0xff,
        (byte)(&UNK_0802ea97)[iVar1] + param_2 & 0xff,0);
  sub_8004596(&DAT_0802eab4 + iVar5 * 8,(byte)(&UNK_0802ea98)[iVar1] + param_1 & 0xff,
        (byte)(&UNK_0802ea99)[iVar1] + param_2 & 0xff,0);
  sub_8004596(&DAT_0802eab4 + iVar6 * 8,(byte)(&UNK_0802ea9a)[iVar1] + param_1 & 0xff,
        (byte)(&UNK_0802ea9b)[iVar1] + param_2 & 0xff,0);
 }
 return;
}

/* @@ 0x0802EAD4 sub_802EAD4 | 58B | hexrays | callers(2): sub_802E3E8, sub_802F270 */
unsigned __int8 *__fastcall sub_802EAD4(unsigned int a1, unsigned int a2, unsigned int a3)
{
 int v3; // r4
 v3 = 0;
 if ( a1 == 65 )
 {
  v3 = 13;
 }
 else if ( a1 >= 0x41 )
 {
  if ( a1 == 67 )
  {
   v3 = 15;
  }
  else if ( a1 >= 0x43 )
  {
   if ( a1 == 69 )
   {
    v3 = 17;
   }
   else if ( a1 < 0x45 )
   {
    v3 = 16;
   }
  }
  else
  {
   v3 = 14;
  }
 }
 return sub_8004596((int)&unk_802EB10 + 8 * v3, a2, a3, 0);
}

/* @@ 0x0802EBA0 sub_802EBA0 | 108B | hexrays | callers(4): sub_8004BA0, sub_8004D84, sub_80050A6, sub_802FD98 */
int __fastcall sub_802EBA0(int a1, unsigned int a2)
{
 unsigned int v2; // r2
 v2 = (unsigned __int8)(a2 - 32);
 if ( v2 < 0x60 )
 {
LABEL_17:
  if ( (byte_2000104D & 0x80) == 0 )
   return (unsigned __int8)v2;
  goto LABEL_18;
 }
 if ( a2 - 15 < 0x11 )
 {
  LOBYTE(v2) = a2 + 81;
  goto LABEL_17;
 }
 if ( a2 )
 {
  if ( a2 < 0xF )
  {
   LOBYTE(v2) = a2 + 112;
   goto LABEL_17;
  }
  if ( a2 >= 0xF0 && a2 != 255 )
  {
   LOBYTE(v2) = a2 - 113;
   goto LABEL_17;
  }
 }
 if ( (unsigned __int8)(a2 + 96) >= 0x40u )
 {
  LOBYTE(v2) = -1;
  goto LABEL_17;
 }
 if ( (byte_2000104D & 0x80) == 0 )
 {
  LOBYTE(v2) = 63;
  return (unsigned __int8)v2;
 }
 if ( a1 == 3 )
  LOBYTE(v2) = -1;
 else
  LOBYTE(v2) = a2 - 18;
LABEL_18:
 if ( a2 == 92 )
  LOBYTE(v2) = -114;
 return (unsigned __int8)v2;
}

/* @@ 0x0802EC0C sub_802EC0C | 194B | hexrays | callers(1): sub_8033990 */
int __fastcall sub_802EC0C(unsigned int a1, unsigned int a2)
{
 int result; // r0
 result = 18;
 if ( byte_20001098 < 0 )
 {
  switch ( ((unsigned __int8)byte_20001098 >> 2) & 0x1F )
  {
   case 0:
    if ( (byte_20001098 & 1) != 0 )
    {
     result = 16;
     goto LABEL_14;
    }
    if ( (byte_20001098 & 2) == 0 )
     goto LABEL_15;
    result = 17;
    goto LABEL_14;
   case 1:
    result = (unsigned __int8)byte_20001099 >> 7;
    goto LABEL_13;
   case 2:
    if ( byte_20001099 < 0 )
     result = 3;
    else
     result = 2;
    goto LABEL_14;
   case 3:
    result = 4;
    goto LABEL_14;
   case 4:
    result = 5;
    goto LABEL_14;
   case 5:
    result = 6;
    goto LABEL_14;
   case 6:
    result = 7;
    goto LABEL_14;
   case 7:
    if ( byte_20001099 < 0 )
     result = 9;
    else
     result = 8;
    goto LABEL_14;
   case 8:
    if ( byte_20001099 < 0 )
     result = 11;
    else
     result = 10;
    goto LABEL_14;
   case 9:
    result = 12;
    goto LABEL_14;
   case 0xA:
    if ( (byte_20001098 & 1) != 0 )
    {
     result = 15;
    }
    else if ( (byte_20001098 & 2) != 0 )
    {
     result = 14;
    }
    else
    {
     result = 13;
    }
    goto LABEL_14;
   default:
LABEL_13:
    if ( result != 18 )
    {
LABEL_14:
     sub_8004596((int)&unk_802ECD0 + 8 * result, a1, a2, 0);
LABEL_15:
     result = sub_802F002(a1, a2, 42, 15);
    }
    break;
  }
 }
 return result;
}

/* @@ 0x0802ED60 sub_802ED60 | 222B | hexrays | callers(1): sub_8058200 | strings: CW-R; RTTY; RTTY-R */
unsigned int __fastcall sub_802ED60(int a1, signed __int8 a2, int a3)
{
 int v5; // r6
 int v6; // r7
 int v7; // r2
 const char *v8; // r1
 unsigned __int8 v9; // r0
 _DWORD v11[6]; // [sp+8h] [bp-30h] BYREF
 int v12; // [sp+20h] [bp-18h] BYREF
 v12 = a1;
 v5 = (unsigned __int8)byte_200010FF >> 3;
 v6 = (unsigned __int8)byte_200010FF >> 2;
 sub_8030648(v11, 20);
 switch ( v5 )
 {
  case 1:
   v11[0] = 4346700;
   if ( (v6 & 1) != 0 )
    goto LABEL_11;
   goto LABEL_19;
  case 2:
   v11[0] = 4346709;
   if ( (v6 & 1) != 0 )
    goto LABEL_11;
   goto LABEL_19;
  case 3:
   v7 = 3;
   v8 = (const char *)&unk_802EF68;
   goto LABEL_17;
  case 4:
   v7 = 5;
   v8 = "CW-R";
   goto LABEL_17;
  case 5:
   v7 = 5;
   v8 = "RTTY";
   goto LABEL_17;
  case 6:
   v7 = 7;
   v8 = "RTTY-R";
   goto LABEL_17;
  case 7:
   v8 = (const char *)&unk_802EF5C;
   if ( (v6 & 1) != 0 )
    goto LABEL_10;
   v7 = 3;
   goto LABEL_17;
  case 8:
   v8 = (const char *)&unk_802EF60;
   if ( (v6 & 1) != 0 )
   {
LABEL_10:
    ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v11, v8, 3);
LABEL_11:
    sub_80306FE(v11, &unk_802EF64);
   }
   else
   {
    v7 = 3;
LABEL_17:
    ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v11, v8, v7);
   }
LABEL_19:
   if ( a3 != 1 )
    return sub_8004BA0(2, (char *)v11, 20, &v12, a2, 1);
   v9 = sub_803071C(v11);
   return ((int (__fastcall *)(int, _DWORD *, _DWORD, _DWORD, _DWORD, int))sub_802FFD2)(
       2,
       v11,
       v9,
       (unsigned __int8)v12,
       a2,
       1);
  case 9:
   v11[0] = 5064279;
   goto LABEL_19;
  case 10:
   v7 = 3;
   v8 = (const char *)&unk_802EF50;
   goto LABEL_17;
  default:
   goto LABEL_19;
 }
}

/* @@ 0x0802EE58 sub_802EE58 | 50B | hexrays | callers(1): sub_80587A8 */
unsigned __int8 *__fastcall sub_802EE58(unsigned __int8 *result, unsigned int a2)
{
 int v2; // r2
 v2 = ((unsigned __int8)byte_200010F6 >> 1) & 3;
 if ( v2 == 1 )
  return sub_8004596((int)&unk_802EE9C, (unsigned int)result, a2, 0);
 if ( v2 == 2 )
  return sub_8004596((int)&unk_802EEA4, (unsigned int)result, a2, 0);
 return result;
}

/* @@ 0x0802EEAC sub_802EEAC | 64B | hexrays | callers(28): sub_802F002, sub_8031CEE, sub_80343B4, sub_80348F4, sub_803520E */
unsigned int __fastcall sub_802EEAC(unsigned int result, unsigned int a2, int a3)
{
 if ( result < 0xC8 )
 {
  if ( (unsigned __int16)(result + a3) >= 0xC8u )
   LOBYTE(a3) = -56 - result;
  result += (unsigned int)&byte_20000008[200 * (a2 >> 3)];
  a3 = (unsigned __int8)a3;
  if ( (_BYTE)a3 )
  {
   do
   {
    *(_BYTE *)result++ |= 1 << (a2 & 7);
    --a3;
   }
   while ( a3 );
  }
 }
 return result;
}

/* @@ 0x0802EEEC sub_802EEEC | 100B | hexrays | callers(1): sub_803E128 */
unsigned int __fastcall sub_802EEEC(unsigned int result, unsigned int a2, __int16 a3, unsigned int a4, int a5)
{
 char v5; // r5
 unsigned __int8 i; // r7
 bool v7; // cf
 if ( a4 && result < 0xC8 )
 {
  if ( (unsigned __int16)(result + a3) >= 0xC8u )
   LOBYTE(a3) = -56 - result;
  v5 = 1 << (a2 & 7);
  result += (unsigned int)&byte_20000008[200 * (a2 >> 3)];
  LOBYTE(a2) = 0;
  for ( i = 0; ; i = 0 )
  {
   while ( i < a4 )
   {
    v7 = (unsigned __int8)a2 >= (unsigned int)(unsigned __int8)a3;
    LOBYTE(a2) = a2 + 1;
    if ( v7 )
     break;
    *(_BYTE *)result++ |= v5;
    ++i;
   }
   a2 = (unsigned __int8)(a5 + a2);
   if ( a2 >= (unsigned __int8)a3 )
    break;
   result += a5;
  }
 }
 return result;
}

/* @@ 0x0802EF6C sub_802EF6C | 134B | hexrays | callers(1): sub_803A884 */
int __fastcall sub_802EF6C(int a1, unsigned int a2, signed int a3, int a4, _BYTE *a5)
{
 int v5; // r6
 unsigned int v6; // r7
 int v7; // r6
 unsigned int v8; // r0
 _WORD v10[2]; // [sp+8h] [bp-20h] BYREF
 _WORD v11[14]; // [sp+Ch] [bp-1Ch] BYREF
 if ( a1 % a3 )
  a1 = (a3 + a1) / a3 * a3;
 v5 = ((unsigned __int16)a1 >> 1) + a3 * a4;
 v6 = (unsigned __int8)(v5 / (unsigned __int16)a1);
 if ( !(unsigned __int8)(v5 / (unsigned __int16)a1) )
  v6 = 1;
 v7 = v6;
 if ( v6 < 8 )
  v7 = 8;
 if ( a2 >= a3 )
 {
  if ( (int)a2 < (unsigned __int16)a1 - a3 )
  {
   v11[0] = a3;
   v11[1] = a1 - 2 * a3;
   v10[0] = 2 * v6;
   v10[1] = 2 * (a4 - v7 - v6);
   v8 = ((unsigned int)(unsigned __int8)((int (__fastcall *)(unsigned int, _WORD *, _WORD *, int, _DWORD, int))sub_8030754)(
                      a2,
                      v11,
                      v10,
                      2,
                      0,
                      1)
     + 1) << 16 >> 17;
  }
  else
  {
   LOBYTE(v8) = a4 - v7;
  }
 }
 else
 {
  LOBYTE(v8) = 0;
 }
 *a5 = v8;
 return v7;
}

/* @@ 0x0802EFF2 sub_802EFF2 | 16B | hexrays | callers(5): sub_805C4E0, sub_805E284, sub_805E33A, sub_805E4BA, sub_8065F4E */
int __fastcall sub_802EFF2(unsigned int a1, unsigned int a2, unsigned int a3)
{
 if ( a3 < a1 )
  a3 = a1;
 if ( a2 > a3 )
  LOBYTE(a2) = a3;
 return (unsigned __int8)a2;
}

/* @@ 0x0802F002 sub_802F002 | 248B | hexrays | callers(18): sub_802E524, sub_802EC0C, sub_8030124, sub_8033990, sub_80343B4 */
unsigned __int8 *__fastcall sub_802F002(unsigned int a1, unsigned int a2, char a3, char a4)
{
 unsigned __int8 v8; // r7
 unsigned __int8 v9; // r8
 unsigned __int8 v10; // r10
 char v11; // r11
 unsigned __int8 v12; // r6
 v8 = a1 + 4;
 v9 = a3 - 8;
 sub_802EEAC((unsigned __int8)(a1 + 4), a2, (unsigned __int8)(a3 - 8));
 sub_802EEAC(v8, (unsigned __int8)(a2 + 1), v9);
 v10 = a4 - 8;
 sub_802F0FA(a1, (unsigned __int8)(a2 + 4), (unsigned __int8)(a4 - 8));
 sub_802F0FA((unsigned __int8)(a1 + 1), (unsigned __int8)(a2 + 4), (unsigned __int8)(a4 - 8));
 v11 = a4 + a2;
 sub_802EEAC(v8, (unsigned __int8)(v11 - 2), v9);
 sub_802EEAC(v8, (unsigned __int8)(v11 - 1), v9);
 v12 = a3 + a1;
 sub_802F0FA((unsigned __int8)(v12 - 2), (unsigned __int8)(a2 + 4), v10);
 sub_802F0FA((unsigned __int8)(v12 - 1), (unsigned __int8)(a2 + 4), v10);
 sub_8004596((int)&unk_802F0D0, a1, a2, 0);
 v12 -= 4;
 sub_8004596((int)&unk_802F0D8, v12, a2, 0);
 sub_8004596((int)&unk_802F0E0, v12, (unsigned __int8)(v11 - 4), 0);
 return sub_8004596((int)&unk_802F0E8, a1, (unsigned __int8)(v11 - 4), 0);
}

/* @@ 0x0802F0FA sub_802F0FA | 118B | hexrays | callers(20): sub_802F002, sub_8031CEE, sub_80343B4, sub_80348F4, sub_803520E */
unsigned int __fastcall sub_802F0FA(unsigned int result, unsigned int a2, int a3)
{
 unsigned int v3; // r3
 unsigned int v4; // r3
 int v5; // r5
 int v6; // r6
 if ( result < 0xC8 && a2 < 0x80 && a3 )
 {
  if ( (unsigned __int16)(a2 + a3) >= 0x80u )
   a3 = (unsigned __int8)(0x80 - a2);
  v3 = a2 >> 3;
  if ( a2 >> 3 < 0x10 )
  {
   result += (unsigned int)&byte_20000008[200 * v3];
   v4 = 16 - v3;
   do
   {
    if ( a3 < 8 )
     v5 = (unsigned __int8)a3;
    else
     v5 = 8;
    v6 = a2 & 7;
    LOBYTE(a2) = 0;
    *(_BYTE *)result |= byte_802F174[v5] << v6;
    if ( 8 - v6 >= v5 )
     LOWORD(a3) = a3 - v5;
    else
     LOWORD(a3) = a3 + v6 - 8;
    a3 = (__int16)a3;
    if ( (__int16)a3 < 1 )
     break;
    result += 200;
    --v4;
   }
   while ( v4 );
  }
 }
 return result;
}

/* @@ 0x0802F180 sub_802F180 | 240B | hexrays | callers(1): sub_8033990 */
unsigned int __fastcall sub_802F180(char a1, unsigned __int8 a2)
{
 _BYTE v5[24]; // [sp+8h] [bp-18h] BYREF
 v5[0] = a1;
 sub_8030046(&byte_2000106F, 1);
 sub_8004BA0(2, &byte_2000106F, 1, v5, a2, 0);
 v5[0] = a1 + 6;
 sub_8030046(&byte_20001070, 1);
 sub_8004BA0(2, &byte_20001070, 1, v5, a2, 0);
 v5[0] = a1 + 13;
 sub_8030046(&byte_20001071, 1);
 sub_8004BA0(2, &byte_20001071, 1, v5, a2, 0);
 v5[0] = a1 + 15;
 sub_8030046(&byte_20001072, 1);
 sub_8004BA0(2, &byte_20001072, 1, v5, a2, 0);
 v5[0] = a1 + 21;
 sub_8030046(&byte_20001073, 1);
 sub_8004BA0(2, &byte_20001073, 1, v5, a2, 0);
 v5[0] = a1 + 27;
 sub_8030046(&byte_20001074, 1);
 return sub_8004BA0(2, &byte_20001074, 1, v5, a2, 0);
}

/* @@ 0x0802F270 sub_802F270 | 114B | hexrays | callers(1): sub_8033990 */
void __fastcall sub_802F270(char a1, unsigned __int8 a2)
{
 char v2; // [sp+8h] [bp-18h] BYREF
 if ( (unsigned __int8)byte_2000107F >> 5 == 4 )
 {
  v2 = a1 - 16;
  sub_8004BA0(4, &byte_20001080, 5, &v2, a2, 1);
 }
 else
 {
  sub_802EAD4((unsigned __int8)byte_20001080, a1, (unsigned __int8)(a2 + 3));
  sub_802E3E8();
  sub_802E3E8();
 }
}

/* @@ 0x0802F2E2 sub_802F2E2 | 112B | hexrays | callers(1): sub_8033990 */
unsigned int __fastcall sub_802F2E2(int a1, signed __int8 a2)
{
 int v3; // r6
 int v4; // r0
 int v6; // [sp+Ch] [bp-14h] BYREF
 v6 = a1;
 if ( byte_2000104D < 0 )
 {
  if ( (byte_2000104D & 0x20) != 0 )
   v3 = 8;
  else
   v3 = 7;
 }
 else
 {
  v3 = 3;
 }
 v4 = sub_802FD28(byte_20001085, 16);
 if ( (unsigned __int8)sub_802FD98(v3, byte_20001085, v4, 0, 0, 0) < 0x8Eu )
  return sub_8004BA0(v3, byte_20001085, 16, &v6, a2, 0);
 else
  return sub_802FFD2(v3, byte_20001085, 16, 199, a2, 0);
}

/* @@ 0x0802F358 sub_802F358 | 300B | hexrays | callers(5): sub_803CECC, sub_803EEA4, sub_803F890, sub_8043B1C, sub_8043CC4 */
int __fastcall sub_802F358(unsigned int a1, unsigned int a2, char *a3, int a4, int a5)
{
 unsigned __int8 v9; // r4
 int v10; // r1
 int result; // r0
 int v12; // r10
 char *v13; // r0
 int v14; // r2
 bool v15; // cf
 unsigned __int8 v16; // r5
 unsigned __int8 v17; // r6
 int v18; // r0
 int v19; // r0
 char v20; // [sp+8h] [bp-28h] BYREF
 char v21; // [sp+9h] [bp-27h] BYREF
 char v22[38]; // [sp+Ah] [bp-26h] BYREF
 v9 = a1 - 1;
 v20 = a1 - 1;
 v21 = a1 + 2;
 v10 = 0;
 result = (unsigned __int8)a3[1] - 33;
 v12 = (unsigned __int8)result;
 if ( (unsigned __int8)result < 0x60u )
 {
  v13 = (char *)&unk_802F5A0 + 8 * (unsigned __int8)result;
  if ( *((_DWORD *)v13 + 1) && *a3 == 47 )
  {
   sub_8004596((int)v13, a1, a2, a5);
   v10 = 1;
  }
  result = (int)&unk_802F8A0 + 8 * v12;
  if ( *(_DWORD *)(result + 4) )
  {
   v14 = (unsigned __int8)*a3;
   if ( v14 == 92 )
    goto LABEL_10;
   v15 = (unsigned int)(v14 - 65) >= 0x1A;
   if ( (unsigned int)(v14 - 65) >= 0x1A )
    v15 = (unsigned int)(v14 - 48) >= 0xA;
   if ( !v15 )
   {
LABEL_10:
    sub_8004596(result, a1, a2, a5);
    result = (unsigned __int8)*a3;
    if ( result != 92 )
    {
     v16 = a2 - 1;
     v17 = a2 - 1;
     sub_803005E(v9, v17, 7, 8);
     if ( a5 == 1 )
     {
      sub_802FBE8(v9, v17, 7, 8, 1);
      return sub_8004BA0(1, a3, 1, &v20, v16, 1);
     }
     else
     {
      return sub_8004BA0(1, a3, 1, &v20, v16, a5);
     }
    }
    return result;
   }
  }
  if ( v10 )
   return result;
 }
 if ( a4 )
 {
  sub_8004596((int)&unk_802FBA0, v9, (unsigned __int8)(a2 + 1), a5);
  v18 = (unsigned __int8)*a3;
  if ( (unsigned int)(v18 - 33) >= 0x5E )
   LOBYTE(v18) = 32;
  v22[0] = v18;
  v19 = (unsigned __int8)a3[1];
  if ( (unsigned int)(v19 - 33) >= 0x5E )
   LOBYTE(v19) = 32;
  v22[1] = v19;
  return sub_8004BA0(1, v22, 2, &v21, a2 + 4, a5);
 }
 return result;
}

/* @@ 0x0802F47E sub_802F47E | 288B | hexrays | callers(1): sub_8036142 */
void __fastcall sub_802F47E(unsigned int a1, unsigned int a2, char *a3, int a4, char a5)
{
 unsigned __int8 v9; // r9
 int v10; // r1
 unsigned __int8 v11; // r0
 int v12; // r10
 unsigned __int8 *v13; // r0
 unsigned __int8 *v14; // r0
 int v15; // r2
 bool v16; // cf
 int v17; // r0
 int v18; // r0
 char v19[2]; // [sp+10h] [bp-28h] BYREF
 unsigned __int8 v20; // [sp+12h] [bp-26h] BYREF
 unsigned __int8 v21[37]; // [sp+13h] [bp-25h] BYREF
 v9 = a1 - 2;
 v21[0] = a1 - 2;
 v20 = a1 + 4;
 v10 = 0;
 v11 = a3[1] - 33;
 v12 = v11;
 if ( v11 < 0x60u )
 {
  v13 = (unsigned __int8 *)&unk_802F5A0 + 8 * v11;
  if ( *((_DWORD *)v13 + 1) && *a3 == 47 )
  {
   sub_80045D4(v13, a1, a2, 0, 0, 0, 2, 0);
   v10 = 1;
  }
  v14 = (unsigned __int8 *)&unk_802F8A0 + 8 * v12;
  if ( *((_DWORD *)v14 + 1) )
  {
   v15 = (unsigned __int8)*a3;
   if ( v15 == 92 )
    goto LABEL_10;
   v16 = (unsigned int)(v15 - 65) >= 0x1A;
   if ( (unsigned int)(v15 - 65) >= 0x1A )
    v16 = (unsigned int)(v15 - 48) >= 0xA;
   if ( !v16 )
   {
LABEL_10:
    sub_80045D4(v14, a1, a2, 0, 0, 0, 2, 0);
    if ( *a3 != 92 )
    {
     sub_803005E(v9, (unsigned __int8)(a2 - 2), 14, 16);
     sub_8004D84(1, a3, 1, v21, a2 - 2, 0);
    }
    return;
   }
  }
  if ( v10 )
   return;
 }
 if ( a4 )
 {
  sub_80045D4(byte_802FBA0, (unsigned __int8)(a1 - 1), (unsigned __int8)(a2 + 1), 0, 0, 0, 2, a5);
  v17 = (unsigned __int8)*a3;
  if ( (unsigned int)(v17 - 33) >= 0x5E )
   LOBYTE(v17) = 32;
  v19[0] = v17;
  v18 = (unsigned __int8)a3[1];
  if ( (unsigned int)(v18 - 33) >= 0x5E )
   LOBYTE(v18) = 32;
  v19[1] = v18;
  sub_8004D84(1, v19, 2, &v20, a2 + 8, 0);
 }
}

/* @@ 0x0802FBA8 sub_802FBA8 | 58B | hexrays | callers(4): sub_8036142, sub_803CECC, sub_8043B1C, sub_8043CC4 */
int __fastcall sub_802FBA8(_BYTE *a1)
{
 int v1; // r1
 int v2; // r2
 v1 = 0;
 v2 = (unsigned __int8)a1[1];
 if ( (unsigned int)(v2 - 33) < 0x5E )
 {
  v1 = 1128 * (*a1 != 47) + 134625984 + 12 * v2 - 396;
  if ( !**(_BYTE **)(1128 * (*a1 != 47) + 134625984 + 12 * v2 - 392) )
   return 134625996;
 }
 return v1;
}

/* @@ 0x0802FBE8 sub_802FBE8 | 176B | hexrays | callers(38): sub_802F358, sub_8030124, sub_8031BA6, sub_8031CEE, sub_8033990 */
unsigned int __fastcall sub_802FBE8(unsigned int result, unsigned int a2, __int16 a3, __int16 a4, int a5)
{
 unsigned int v5; // r5
 int v6; // r6
 int v7; // r7
 unsigned __int8 v8; // r1
 _BYTE *v9; // r3
 _BYTE *v10; // r6
 int v11; // r7
 _BYTE *v12; // r6
 int v13; // r7
 v5 = a2 >> 3;
 v6 = a2 & 7;
 if ( (unsigned __int16)(a4 + a2) >= 0x81u )
  LOBYTE(a4) = 0x80 - a2;
 if ( (unsigned __int16)((unsigned __int8)a4 + (_WORD)v6) < 9u )
  v7 = (unsigned __int8)a4;
 else
  v7 = (unsigned __int8)(8 - v6);
 v8 = a4 - v7;
 if ( result < 0xC8 )
 {
  if ( (unsigned __int16)(result + a3) >= 0xC8u )
   LOBYTE(a3) = -56 - result;
  while ( v5 < 0x10 && v7 )
  {
   v9 = (char *)&unk_80300E4 + 8 * v6 + v7 - 1;
   if ( a5 )
   {
    if ( (_BYTE)a3 )
    {
     v12 = &byte_20000008[200 * v5 + result];
     v13 = (unsigned __int8)a3;
     do
     {
      *v12++ ^= *v9;
      --v13;
     }
     while ( v13 );
    }
   }
   else if ( (_BYTE)a3 )
   {
    v10 = &byte_20000008[200 * v5 + result];
    v11 = (unsigned __int8)a3;
    do
    {
     *v10++ |= *v9;
     --v11;
    }
    while ( v11 );
   }
   if ( v8 < 9u )
    v7 = v8;
   else
    v7 = 8;
   v8 -= v7;
   v5 = (unsigned __int8)(v5 + 1);
   v6 = 0;
  }
 }
 return result;
}

/* @@ 0x0802FC9C sub_802FC9C | 60B | hexrays | callers(2): sub_8040234, sub_80403BE */
unsigned int __fastcall sub_802FC9C(int a1, unsigned __int8 a2, int a3, int a4)
{
 char v8[12]; // [sp+8h] [bp-20h] BYREF
 int v9; // [sp+14h] [bp-14h] BYREF
 v9 = a1;
 sub_8030648(v8, 5);
 sub_8030688(v8, a3, a4);
 sub_803002E(v8, 5);
 return sub_8004BA0(3, v8, 5, &v9, a2, 0);
}

/* @@ 0x0802FCD8 sub_802FCD8 | 80B | ghidra | callers(1): sub_8031CEE */
void sub_802FCD8(uint param_1,byte *param_2,uint param_3,byte param_4,char param_5,char param_6)
{
 uint uVar1;
 uint uVar2;
 byte local_20 [4];
 uVar1 = sub_802FD28((int)param_2,param_3);
 if (uVar1 != 0) {
  uVar2 = sub_802FD98(param_1,param_2,uVar1,0,0,(char *)0x0);
  local_20[0] = param_5 + (char)(0xc9 - (uVar2 & 0xff) >> 1);
  sub_8004BA0(param_1,param_2,uVar1,local_20,param_4,param_6);
 }
 return;
}

/* @@ 0x0802FD28 sub_802FD28 | 92B | ghidra | callers(81): sub_8004FE4, sub_8005416, sub_8005496, sub_8005540, sub_802F2E2 */
uint sub_802FD28(int param_1,uint param_2)
{
 bool bVar1;
 uint uVar2;
 byte bVar3;
 int iVar4;
 uint uVar5;
 iVar4 = 0;
 bVar3 = 0;
 uVar5 = 0;
 if (0 < (int)param_2) {
  do {
   bVar1 = sub_8030650((byte *)(uVar5 + param_1));
   if (bVar1) {
    if ((-1 < (int)((uint)DAT_2000104d << 0x18)) ||
     (uVar2 = sub_80310E4((uint *)(uVar5 + param_1),(uint *)&DAT_0802fd84,2), uVar2 != 0)) {
     iVar4 = uVar5 + 2;
    }
    uVar5 = uVar5 + 1 & 0xff;
   }
   else if (*(char *)(uVar5 + param_1) != ' ') {
    iVar4 = uVar5 + 1;
   }
   bVar3 = (byte)iVar4;
   uVar5 = uVar5 + 1 & 0xff;
  } while ((int)uVar5 < (int)param_2);
 }
 if (bVar3 < param_2) {
  param_2 = (uint)bVar3;
 }
 return param_2;
}

/* @@ 0x0802FD88 sub_802FD88 | 16B | hexrays | callers(26): sub_8036142, sub_8039EB0, sub_803A12C, sub_803A2E0, sub_803A5D4 */
int __fastcall sub_802FD88(int a1, int a2, int a3, int a4, int a5)
{
 return sub_802FD98(a1, a2, a3, 0, a4, a5);
}

/* @@ 0x0802FD98 sub_802FD98 | 570B | hexrays | callers(8): sub_8004FE4, sub_8005416, sub_8005496, sub_8005540, sub_802F2E2 */
unsigned int __fastcall sub_802FD98(
    unsigned int a1,
    unsigned __int8 *a2,
    unsigned __int8 a3,
    unsigned __int8 a4,
    unsigned __int8 a5,
    _BYTE *a6)
{
 unsigned int v6; // r4
 unsigned int v10; // r8
 int v11; // r9
 bool v12; // zf
 int v13; // r5
 unsigned int v14; // r0
 int v15; // r11
 int v16; // r0
 int v17; // r5
 unsigned int v18; // r4
 bool v19; // zf
 unsigned int v20; // r2
 int v21; // r11
 unsigned int v22; // r0
 bool v23; // zf
 bool v24; // zf
 bool v25; // zf
 int v27; // [sp+0h] [bp-40h]
 _BYTE v28[4]; // [sp+4h] [bp-3Ch] BYREF
 _BYTE v29[8]; // [sp+8h] [bp-38h] BYREF
 int v30; // [sp+10h] [bp-30h]
 int v31; // [sp+14h] [bp-2Ch]
 v6 = a1;
 v10 = 0;
 v27 = 0;
 v11 = 0;
 v30 = 1;
 v31 = 0;
 if ( a6 )
  *a6 = 0;
 if ( (byte_2000104D & 0x80) == 0 )
  v27 = 1;
 if ( a1 != 6 )
 {
  v12 = a1 == 7;
  if ( a1 != 7 )
   v12 = a1 == 8;
  if ( v12 || a1 == 9 )
  {
   v31 = 1;
   if ( a1 != 7 )
    v30 = 2;
  }
  while ( 1 )
  {
   if ( !a3 )
    return v10;
   v13 = 0;
   if ( v31 )
   {
    v13 = sub_8030650(a2);
    if ( v13 )
     v6 = 11;
    else
     v6 = 10;
   }
   if ( !v27 && v13 )
   {
    if ( a3 < 2u )
     goto LABEL_88;
    v14 = sub_80048F2(a2);
   }
   else
   {
    if ( !v27 || !sub_8030650(a2) )
    {
     v14 = sub_802EBA0(v6, *a2);
LABEL_26:
     v15 = 1;
     goto LABEL_30;
    }
    v14 = sub_802EBA0(v6, 0x10u);
    if ( a3 < 2u )
     goto LABEL_26;
   }
   v15 = 2;
LABEL_30:
   sub_80055A4((int)v29, v6, v14, v28);
   if ( a4 )
   {
    if ( !v27 && v13 && a4 == 1 )
     v10 = (unsigned __int16)(v10 + (v28[0] + v29[0]) * v30 / 2);
   }
   else
   {
    v10 = (unsigned __int16)(v10 + v30 * (v28[0] + v29[0]));
   }
   if ( !v11 )
   {
    if ( a6 && a5 >= v10 )
     *a6 += v15;
    else
     v11 = 1;
   }
   a2 += v15;
   a3 -= v15;
   if ( v27 || !v13 || a4 < 2u )
   {
    if ( a4 )
     --a4;
   }
   else
   {
    a4 -= 2;
   }
  }
 }
 while ( a3 )
 {
  v16 = sub_8030664(a2);
  v17 = v16;
  if ( v16 == 1 )
  {
   v18 = 11;
  }
  else if ( v16 == 2 )
  {
   v18 = 10;
  }
  else
  {
   v18 = 3;
  }
  if ( v27 )
   goto LABEL_59;
  v19 = v16 == 0;
  if ( v16 )
   v19 = v16 == 2;
  if ( v19 )
  {
LABEL_59:
   if ( !v27 || v16 != 1 )
   {
    v20 = sub_802EBA0(v18, *a2);
LABEL_63:
    v21 = 1;
    goto LABEL_67;
   }
   v20 = sub_802EBA0(v18, 0x10u);
   if ( a3 < 2u )
    goto LABEL_63;
  }
  else
  {
   if ( a3 < 2u )
   {
LABEL_88:
    v25 = v11 == 0;
    if ( !v11 )
     v25 = a4 == 0;
    if ( v25 )
     *a6 += a3;
    return v10;
   }
   v20 = sub_80048F2(a2);
  }
  v21 = 2;
LABEL_67:
  sub_80055A4((int)v29, v18, v20, v28);
  if ( !a4 )
  {
   LOWORD(v22) = v28[0] + v29[0] + (_WORD)v10;
LABEL_76:
   v10 = (unsigned __int16)v22;
   goto LABEL_77;
  }
  v23 = v27 == 0;
  if ( !v27 )
   v23 = v17 == 1;
  if ( v23 )
   v23 = a4 == 1;
  if ( v23 )
  {
   v22 = v10 + (v28[0] + v29[0]) / 2;
   goto LABEL_76;
  }
LABEL_77:
  if ( !v11 )
  {
   if ( a6 && a5 >= v10 )
    *a6 += v21;
   else
    v11 = 1;
  }
  a2 += v21;
  a3 -= v21;
  if ( v27 )
   goto LABEL_45;
  v24 = v17 == 0;
  if ( v17 )
   v24 = v17 == 2;
  if ( v24 || a4 < 2u )
  {
LABEL_45:
   if ( a4 )
    --a4;
  }
  else
  {
   a4 -= 2;
  }
 }
 return v10;
}

/* @@ 0x0802FFD2 sub_802FFD2 | 86B | hexrays | callers(3): sub_802ED60, sub_802F2E2, sub_802FCD8 */
void __fastcall sub_802FFD2(unsigned int a1, unsigned __int8 *a2, int a3, int a4, unsigned __int8 a5, char a6)
{
 int v9; // r0
 char v10; // r5
 unsigned __int8 v11; // r0
 char v12; // r0
 _BYTE v13[32]; // [sp+8h] [bp-20h] BYREF
 sub_802FD28((int)a2, a3);
 v10 = v9;
 if ( v9 )
 {
  v11 = sub_802FD98(a1, a2, v9, 0, 0, 0);
  if ( a4 < v11 )
   v12 = 0;
  else
   v12 = a4 - v11 + 1;
  v13[0] = v12;
  sub_8004BA0(a1, (char *)a2, v10, v13, a5, a6);
 }
}

/* @@ 0x0803002E sub_803002E | 24B | hexrays | callers(1): sub_802FC9C */
_BYTE *__fastcall sub_803002E(_BYTE *result, int a2)
{
 for ( ; a2; a2 = (unsigned __int8)(a2 - 1) )
 {
  if ( *result == 48 )
   *result = 15;
  ++result;
 }
 return result;
}

/* @@ 0x08030046 sub_8030046 | 24B | hexrays | callers(11): sub_802F180, sub_803B280, sub_803D6B8, sub_803DDD0, sub_803DFB6 */
_BYTE *__fastcall sub_8030046(_BYTE *result, int a2)
{
 for ( ; a2; a2 = (unsigned __int8)(a2 - 1) )
 {
  if ( *result == 48 )
   *result = 15;
  ++result;
 }
 return result;
}

/* @@ 0x0803005E sub_803005E | 134B | hexrays | callers(10): sub_802E524, sub_802F358, sub_802F47E, sub_8030124, sub_8031CEE */
unsigned int __fastcall sub_803005E(unsigned int result, unsigned int a2, __int16 a3, __int16 a4)
{
 unsigned int v4; // r4
 int v5; // r5
 int v6; // r6
 unsigned __int8 v7; // r1
 char v8; // r3
 _BYTE *v9; // r5
 int v10; // r6
 v4 = a2 >> 3;
 v5 = a2 & 7;
 if ( (unsigned __int16)(a4 + a2) >= 0x81u )
  LOBYTE(a4) = 0x80 - a2;
 if ( (unsigned __int16)((unsigned __int8)a4 + (_WORD)v5) < 9u )
  v6 = (unsigned __int8)a4;
 else
  v6 = (unsigned __int8)(8 - v5);
 v7 = a4 - v6;
 if ( result < 0xC8 )
 {
  if ( (unsigned __int16)(result + a3) >= 0xC8u )
   LOBYTE(a3) = -56 - result;
  while ( v4 < 0x10 && v6 )
  {
   v8 = ~byte_80300E4[8 * v5 - 1 + v6];
   if ( (_BYTE)a3 )
   {
    v9 = &byte_20000008[200 * v4 + result];
    v10 = (unsigned __int8)a3;
    do
    {
     *v9++ &= v8;
     --v10;
    }
    while ( v10 );
   }
   if ( v7 < 9u )
    v6 = v7;
   else
    v6 = 8;
   v7 -= v6;
   v4 = (unsigned __int8)(v4 + 1);
   v5 = 0;
  }
 }
 return result;
}

/* @@ 0x08030124 sub_8030124 | 298B | ghidra | callers(1): sub_80303B0 */
int sub_8030124(uint param_1,uint param_2,int param_3,int param_4)
{
 int iVar1;
 int extraout_r0;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 if (param_3 == 1) {
  sub_8004596(&DAT_08030250,param_1 - 3 & 0xff,param_2 - 3 & 0xff,0);
  sub_803005E(param_1 - 1 & 0xff,param_2 - 2 & 0xff,3,5);
  sub_803005E(param_1 - 2 & 0xff,param_2 - 1 & 0xff,5,3);
  return extraout_r0;
 }
 if (1 < param_3 - 2U) {
  return param_4;
 }
 if (param_1 < 7) {
  uVar2 = 0;
 }
 else {
  uVar2 = param_1 - 6;
 }
 if (param_2 < 5) {
  uVar3 = 0;
 }
 else {
  uVar3 = param_2 - 4;
 }
 uVar4 = uVar3 + 1;
 if (param_3 != 2) {
  sub_802FBE8(uVar2 & 0xff,uVar3 & 0xff,0xd,9,0);
  sub_8004596(&UNK_08030258 + ((param_4 % 100) / 10 & 0xffU) * 8,uVar2 + 1 & 0xff,uVar4 & 0xff,1);
  uVar5 = param_4 % 10 & 0xff;
 }
 else {
  uVar5 = (param_4 % 100) / 10 & 0xff;
  sub_8004596(&UNK_080302a8 + uVar5 * 8,uVar2 & 0xff,uVar3 & 0xff,2);
  sub_8004596(&UNK_08030258 + uVar5 * 8,uVar2 + 1 & 0xff,uVar4 & 0xff,0);
  uVar5 = param_4 % 10 & 0xff;
  sub_8004596(&UNK_080302f8 + uVar5 * 8,uVar2 + 7 & 0xff,uVar3 & 0xff,2);
 }
 iVar1 = sub_8004596(&UNK_08030258 + uVar5 * 8,(uint)(byte)((char)uVar2 + 7),uVar4 & 0xff,
           (uint)(param_3 != 2));
 return iVar1;
}

