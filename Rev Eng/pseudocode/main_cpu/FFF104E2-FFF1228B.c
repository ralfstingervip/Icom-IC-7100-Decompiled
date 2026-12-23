/* @@ 0xFFF104E2 sub_FFF104E2 | 638B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF104E2(char param_1)
{
 int iVar1;
 char cVar5;
 byte bVar6;
 byte *pbVar2;
 undefined1 *puVar3;
 uint uVar4;
 byte bVar7;
 undefined4 uVar8;
 undefined3 uVar9;
 iVar1 = sub_FFF0345A();
 if (iVar1 != 0) {
switchD_fff1052a_caseD_4:
  return;
 }
 uVar8 = 0xfff104f5;
 cVar5 = sub_FFF031AC(param_1);
 if (cVar5 == '\0') {
  return;
 }
 if (param_1 == '\0') {
  bVar6 = sub_FFF10DB6(1);
  sub_FFF10DB9(bVar6);
  uVar8 = 0xfff1050a;
  sub_FFF10DEE();
 }
 if (DAT_00008d59 == '\0') {
  return;
 }
 uVar9 = (undefined3)uVar8;
 switch(cVar5) {
 case '\x01':
 case '\x02':
  uVar8 = 0xfff10539;
  pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
  uVar8 = CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8);
  bVar7 = 0x14;
  bVar6 = 1;
  goto LAB_fff105ee;
 case '\x03':
  if (DAT_000088f1 != '\0') {
   uVar8 = 0xfff1058e;
   pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
   sub_FFF0FE8B(pbVar2,0,0xff,DAT_00008d59,CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8));
   if (DAT_00002c14 == 9) {
    puVar3 = (undefined1 *)sub_FFF038F8(9);
    sub_FFF04A1C(*puVar3);
   }
  }
  goto LAB_fff1071e;
 default:
  goto switchD_fff1052a_caseD_4;
 case '\x05':
 case '\x0e':
  if (DAT_000088f1 != '\0') goto switchD_fff1052a_caseD_8;
  goto LAB_fff10750;
 case '\x06':
  uVar8 = CONCAT13((DAT_00008d5d & 0x80) != 0,uVar9);
  pbVar2 = &DAT_0000d5bc;
  bVar7 = 0xff;
  bVar6 = 0;
  goto LAB_fff105ee;
 case '\a':
  sub_FFF0FE8B(&DAT_0000d507,0,0xff,DAT_00008d59,CONCAT13((DAT_00008d5d & 0x80) != 0,uVar9));
  DAT_0000d5ab = DAT_0000d5ab | 4;
  break;
 case '\b':
switchD_fff1052a_caseD_8:
  uVar8 = 0xfff10735;
  pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
  sub_FFF0FE8B(pbVar2,0,0xff,DAT_00008d59,CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8));
LAB_fff10750:
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  break;
 case '\t':
 case '\x0f':
switchD_fff1052a_caseD_9:
  uVar8 = 0xfff10703;
  pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
  uVar8 = CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8);
  goto LAB_fff10719;
 case '\n':
  if (DAT_000088f1 == '\0') {
   if (DAT_000088f2 == '\0') {
    return;
   }
   uVar4 = 0;
  }
  else {
   uVar4 = 1;
  }
  uVar8 = 0xfff1061e;
  pbVar2 = sub_FFF04359(uVar4);
  sub_FFF0FE8B(pbVar2,0,0xff,DAT_00008d59,CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8));
  DAT_0000d5ab = DAT_0000d5ab | 0x80;
  break;
 case '\v':
  uVar8 = 0xfff106bf;
  pbVar2 = sub_FFF04B26();
  sub_FFF0FE8B(pbVar2,0,0x21,DAT_00008d59,CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8));
  sub_FFF04B2D();
  DAT_0000d5ab = DAT_0000d5ab | 2;
  break;
 case '\f':
  if (DAT_000088f1 == '\0') {
   if (DAT_000088f2 == '\0') {
    return;
   }
   pbVar2 = &DAT_0000d53f;
  }
  else {
   pbVar2 = &DAT_0000d540;
  }
  uVar8 = CONCAT13((DAT_00008d5d & 0x80) != 0,uVar9);
LAB_fff10719:
  sub_FFF0FE8B(pbVar2,0,0xff,DAT_00008d59,uVar8);
  goto LAB_fff1071e;
 case '\r':
  if (DAT_000088f1 != '\0') goto switchD_fff1052a_caseD_9;
LAB_fff1071e:
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  break;
 case '\x10':
  uVar8 = 0xfff1055c;
  pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
  uVar8 = CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar8);
  bVar7 = 0x8a;
  bVar6 = 0;
LAB_fff105ee:
  sub_FFF0FE8B(pbVar2,bVar6,bVar7,DAT_00008d59,uVar8);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF10760 sub_FFF10760 | 42B | ghidra | callers(1): sub_FFF0F85A */
bool sub_FFF10760(void)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 bVar3 = (DAT_0000d60e & 0x80) != 0;
 if (bVar3) {
  bVar2 = sub_FFF10DB6(7);
  sub_FFF10DB9(bVar2);
  uVar1 = sub_FFF10DEE();
  if (uVar1 != 0) {
   sub_FFF22685();
  }
 }
 return bVar3;
}

/* @@ 0xFFF1078A sub_FFF1078A | 48B | ghidra | callers(1): sub_FFF0F85A */
undefined4 sub_FFF1078A(void)
{
 byte bVar2;
 uint uVar1;
 undefined4 uVar3;
 uVar3 = 0;
 if (DAT_0000c0d9 == 6) {
  bVar2 = sub_FFF10DB6(7);
  sub_FFF10DB9(bVar2);
  uVar1 = sub_FFF10DEE();
  uVar3 = 1;
  if (uVar1 != 0) {
   sub_FFF3BF6F();
   sub_FFF05BD0(2);
  }
 }
 return uVar3;
}

/* @@ 0xFFF107BA sub_FFF107BA | 909B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF107BA(uint param_1)
{
 uint uVar1;
 char cVar2;
 char cVar4;
 bool bVar5;
 byte bVar6;
 int iVar3;
 char cVar7;
 char *pcVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 undefined4 uVar12;
 undefined3 uVar13;
 byte local_24 [4];
 byte local_20 [4];
 uVar1 = param_1 & 0xff;
 uVar11 = 0x14;
 if (uVar1 == 0) {
  pcVar8 = &DAT_0000b1ea;
  cVar7 = DAT_0000b5c2;
  cVar2 = DAT_0000b1ea;
 }
 else {
  pcVar8 = &DAT_0000b1eb;
  cVar7 = DAT_0000b5c3;
  cVar2 = DAT_0000b1eb;
 }
 if (cVar7 == cVar2) {
  if (((DAT_00008d58 & 0x40) != 0) && (0x31 < DAT_0000da20._0_1_)) {
   DAT_00008d58 = DAT_00008d58 & 0xbf;
  }
 }
 else {
  *pcVar8 = cVar7;
  sub_FFF24386();
  DAT_0000da20._0_1_ = 0;
  uVar10 = 1;
  DAT_00008d58 = DAT_00008d58 | 0x40;
  if ((DAT_0000c0d9 == 0x20) || (DAT_0000c0d9 == 0x21)) {
   uVar11 = 0x50;
  }
  else {
   cVar4 = sub_FFF212A4();
   if ((cVar4 == '\x02') && (uVar1 == 0)) {
    uVar11 = 0x14;
   }
  }
  if ((DAT_00008d58 & 0x20) != 0) {
   uVar9 = ((uint)DAT_00008d5f + (uint)(byte)DAT_0000da08) / 2;
   DAT_00008d5f = (byte)uVar9;
   if (uVar9 == 0) {
    uVar9 = 1;
   }
   uVar10 = uVar11;
   if (uVar9 != 0) {
    uVar10 = uVar11 / uVar9;
   }
   if (uVar10 == 0) {
    uVar10 = 1;
   }
  }
  DAT_00008d59 = cVar7 - cVar2;
  DAT_0000da08._1_1_ = 0;
  DAT_00008d58 = DAT_00008d58 | 0x20;
  if ((char)DAT_00008d59 < '\0') {
   DAT_00008d59 = -DAT_00008d59;
   DAT_00008d5d = DAT_00008d5d & 0x7f;
  }
  else {
   DAT_00008d5d = DAT_00008d5d | 0x80;
  }
  bVar5 = sub_FFF2103B();
  if (bVar5) {
   if ((DAT_0000d5a8 & 1) == 0) {
    DAT_0000aefc = 3;
    sub_FFF24EDF(5,100);
   }
  }
  else {
   sub_FFF05D70();
  }
  bVar5 = sub_FFF0A067();
  if (!bVar5) {
   if (DAT_0000d5b7 == '\x01') {
    if ((DAT_00002c10 == '\0') ||
     ((iVar3 = sub_FFF0346F(), iVar3 == 0 && (iVar3 = sub_FFF0345A(), iVar3 != 0))))
    goto LAB_fff10b2a;
    if ((DAT_00008d5d & 0x80) == 0) {
     uVar12 = sub_FFF03664();
     bVar6 = (byte)uVar12;
    }
    else {
     uVar12 = sub_FFF03660();
     bVar6 = (byte)uVar12;
    }
   }
   else {
    bVar5 = sub_FFF10F04();
    if (!bVar5) {
     bVar5 = sub_FFF2103B();
     if ((((((!bVar5) && (bVar5 = sub_FFF05D26(), !bVar5)) && ((DAT_0000aafc & 0x80) == 0)) &&
       (((DAT_0000aafc & 8) == 0 && ((DAT_0000d5a8 & 8) == 0)))) &&
       ((((DAT_0000d60e & 0x80) == 0 &&
        (((DAT_0000da92 & 0x80) == 0 && ((DAT_00008912 & 0x80) == 0)))) &&
       (bVar5 = sub_FFF3E4C5(), !bVar5)))) &&
      ((((iVar3 = sub_FFF4DDEF(), iVar3 == 0 && (iVar3 = sub_FFF36DD6(), iVar3 == 0)) &&
       (DAT_0000b1f0 != '\x02')) &&
       ((iVar3 = sub_FFF3BD55(DAT_0000c0d9), iVar3 == 0 &&
       (cVar7 = sub_FFF36ECD(), cVar7 == '\0')))))) {
      uVar12 = 0xfff1099d;
      cVar7 = sub_FFF10EC0();
      if (cVar7 == '\0') {
       if (uVar1 == 0) {
        uVar12 = 0xfff109a9;
        sub_FFF43768();
       }
       uVar13 = (undefined3)uVar12;
       if (DAT_0000c0d9 == 0x20) {
        bVar5 = (DAT_00008d5d & 0x80) != 0;
        uVar10 = DAT_00008d59 * uVar10;
        DAT_00008d59 = (100 < uVar10) * 'd' + (100 >= uVar10) * (char)uVar10;
        if (uVar1 == 0) {
         local_24[0] = (byte)(((uint)DAT_0000c0d1 * 100) / 0xff);
         sub_FFF0FE8B(local_24,0,100,DAT_00008d59,CONCAT13(bVar5,uVar13));
         local_24[0] = (&DAT_fff9845f)[local_24[0]];
         sub_FFF434B6(local_24[0]);
        }
        else {
         local_24[0] = (byte)(((uint)DAT_0000d5bc * 100) / 0xff);
         sub_FFF0FE8B(local_24,0,100,DAT_00008d59,CONCAT13(bVar5,uVar13));
         local_24[0] = (&DAT_fff9845f)[local_24[0]];
         sub_FFF434CD(local_24[0]);
        }
       }
       else {
        if (DAT_0000c0d9 != 0x21) {
         cVar7 = sub_FFF212A4();
         if (cVar7 == '\0') {
          if (uVar1 == 0) {
           sub_FFF10CEB();
          }
          else {
           sub_FFF10D0F();
          }
          sub_FFF261CE();
          if ((DAT_0000c0d9 == 0x16) || (DAT_0000c0d9 == 0x24)) {
           sub_FFF11A3B();
          }
         }
         else {
          cVar7 = sub_FFF212A4();
          if (cVar7 == '\x01') {
           sub_FFF10C32(uVar1);
          }
          else if (uVar1 == 0) {
           uVar10 = DAT_00008d59 * uVar10;
           DAT_00008d59 = (100 < uVar10) * 'd' + (100 >= uVar10) * (char)uVar10;
           sub_FFF10B47();
          }
         }
         goto LAB_fff10b2a;
        }
        bVar5 = (DAT_00008d5d & 0x80) != 0;
        uVar10 = DAT_00008d59 * uVar10;
        DAT_00008d59 = (100 < uVar10) * 'd' + (100 >= uVar10) * (char)uVar10;
        if (uVar1 == 0) {
         local_20[0] = (&DAT_fff984c4)[DAT_0000c0d2];
         sub_FFF0FE8B(local_20,0,0x26,DAT_00008d59,CONCAT13(bVar5,uVar13));
         local_20[0] = (&DAT_fff985c4)[local_20[0]];
         sub_FFF43542(local_20[0]);
        }
        else {
         local_20[0] = (byte)((int)(DAT_0000c0d3 - 300) / 5);
         sub_FFF0FE8B(local_20,0,0x78,DAT_00008d59,CONCAT13(bVar5,uVar13));
         sub_FFF43507((byte)(((uint)local_20[0] * 0x100 + 0x80) / 0x79));
        }
       }
       sub_FFF11A3B();
       DAT_0000d5ab = DAT_0000d5ab | 0x10;
      }
     }
     goto LAB_fff10b2a;
    }
    sub_FFF111E5();
    bVar6 = 4;
   }
   sub_FFF05BD0(bVar6);
  }
 }
LAB_fff10b2a:
 if (((DAT_00008d58 & 0x20) != 0) && (uVar11 <= (byte)DAT_0000da08)) {
  DAT_00008d5f = (byte)uVar11;
  DAT_00008d58 = DAT_00008d58 & 0xdf;
 }
 return;
}

/* @@ 0xFFF10B47 sub_FFF10B47 | 28B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF10B47(void)
{
 char cVar1;
 cVar1 = sub_FFF2165E();
 if (cVar1 == '\0') {
  return;
 }
 cVar1 = sub_FFF05B29();
 if (cVar1 == '\0') {
  sub_FFF10B63();
 }
 sub_FFF24EDF(2,0x46);
 return;
}

/* @@ 0xFFF10B63 sub_FFF10B63 | 125B | ghidra | callers(1): sub_FFF10B47 */
void sub_FFF10B63(void)
{
 int iVar1;
 undefined *puVar2;
 int iVar3;
 uint uVar4;
 undefined *local_8;
 iVar1 = sub_FFF10C0D();
 local_8 = &DAT_00002710 + iVar1;
 uVar4 = 3;
 if ((DAT_0000c0cf & 0x40) != 0) {
  uVar4 = 0;
 }
 sub_FFF10D96((uint *)&local_8,uVar4);
 iVar1 = sub_FFF10E72(*(int *)(&DAT_fff7de14 + uVar4 * 8));
 sub_FFF0E4D1((int *)&local_8,iVar1,(DAT_00008d5d & 0x80) != 0);
 iVar1 = (int)(short)((short)local_8 + -10000);
 puVar2 = &DAT_00002706;
 if ((DAT_0000c0cf & 0x40) != 0) {
  puVar2 = &DAT_0000270f;
 }
 if (iVar1 <= (int)puVar2) {
  iVar3 = -(int)puVar2;
  puVar2 = (undefined *)((uint)(iVar3 < iVar1) * iVar1 + (uint)(iVar3 >= iVar1) * iVar3);
 }
 sub_FFF10BE0((short)puVar2);
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 return;
}

/* @@ 0xFFF10BE0 sub_FFF10BE0 | 45B | ghidra | callers(5): sub_FFF058BA, sub_FFF05910, sub_FFF0A529, sub_FFF10B63, sub_FFF21795 */
void sub_FFF10BE0(undefined2 param_1)
{
 if (DAT_0000bf33 == '\0') {
  DAT_0000c113 = param_1;
 }
 else {
  DAT_0000d0f9 = param_1;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 return;
}

/* @@ 0xFFF10C0D sub_FFF10C0D | 37B | ghidra | callers(11): sub_FFF05814, sub_FFF05910, sub_FFF0A529, sub_FFF0B991, sub_FFF0E4E0 */
int sub_FFF10C0D(void)
{
 short sVar1;
 if (DAT_0000bf33 == '\0') {
  sVar1 = DAT_0000c113;
 }
 else {
  sVar1 = DAT_0000d0f9;
 }
 return (int)sVar1;
}

/* @@ 0xFFF10C32 sub_FFF10C32 | 185B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF10C32(uint param_1)
{
 char cVar2;
 char *pcVar1;
 char cVar3;
 if (((((DAT_0000d5f1 & 0x80) == 0) && (cVar2 = sub_FFF05B29(), cVar2 == '\0')) &&
   (!(bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) &&
  ((DAT_00003462 == '\x01' && ((DAT_0000d5a9 & 0x40) == 0)))) {
  pcVar1 = sub_FFF1A63C(param_1 & 0xff);
  cVar2 = *pcVar1;
  if ((DAT_00008d5d & 0x80) == 0) {
   cVar3 = cVar2 - DAT_00008d59;
   if ((int)cVar3 < -(int)DAT_00003468 - (int)DAT_00003467) {
    cVar3 = -DAT_00003468 - DAT_00003467;
   }
  }
  else {
   cVar3 = cVar2 + DAT_00008d59;
   if ((int)DAT_00003467 - (int)DAT_00003468 < (int)cVar3) {
    cVar3 = DAT_00003467 - DAT_00003468;
   }
  }
  if (cVar3 != cVar2) {
   *pcVar1 = cVar3;
   if (cVar3 == '\0') {
    sub_FFF05BD0(1);
   }
   sub_FFF1A79B();
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
  }
  sub_FFF24F9B('\x01');
 }
 return;
}

/* @@ 0xFFF10CEB sub_FFF10CEB | 36B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF10CEB(void)
{
 char cVar1;
 cVar1 = sub_FFF05B29();
 if (cVar1 != '\0') {
  return;
 }
 if ((DAT_00008d5d & 0x80) == 0) {
  DAT_0000aafd = DAT_0000aafd + -1;
 }
 else {
  DAT_0000aafd = DAT_0000aafd + '\x01';
 }
 return;
}

/* @@ 0xFFF10D0F sub_FFF10D0F | 36B | ghidra | callers(1): sub_FFF107BA */
void sub_FFF10D0F(void)
{
 char cVar1;
 cVar1 = sub_FFF05B29();
 if (cVar1 != '\0') {
  return;
 }
 if ((DAT_00008d5d & 0x80) == 0) {
  DAT_0000aaff = DAT_0000aaff + -1;
 }
 else {
  DAT_0000aaff = DAT_0000aaff + '\x01';
 }
 return;
}

/* @@ 0xFFF10D33 sub_FFF10D33 | 25B | ghidra | callers(1): sub_FFF43483 */
void sub_FFF10D33(undefined1 param_1)
{
 if (DAT_0000bf33 == '\0') {
  DAT_0000c417 = param_1;
  return;
 }
 DAT_0000c418 = param_1;
 return;
}

/* @@ 0xFFF10D4C sub_FFF10D4C | 27B | ghidra | callers(3): sub_FFF0AEE4, sub_FFF1268F, sub_FFF43483 */
undefined1 sub_FFF10D4C(void)
{
 undefined1 uVar1;
 if (DAT_0000bf33 == '\0') {
  uVar1 = DAT_0000c417;
 }
 else {
  uVar1 = DAT_0000c418;
 }
 return uVar1;
}

/* @@ 0xFFF10D67 sub_FFF10D67 | 47B | ghidra | callers(1): sub_FFF10D96 */
bool sub_FFF10D67(uint *param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uVar1 = *param_1;
 uVar2 = *(uint *)(&DAT_fff7de18 + (param_2 & 0xff) * 8);
 uVar3 = uVar1;
 if (uVar2 != 0) {
  uVar3 = uVar1 / uVar2;
 }
 uVar3 = uVar3 * uVar2;
 if (uVar1 != uVar3) {
  *param_1 = uVar3;
 }
 return uVar1 != uVar3;
}

/* @@ 0xFFF10D96 sub_FFF10D96 | 32B | ghidra | callers(2): sub_FFF0F95F, sub_FFF10B63 */
void sub_FFF10D96(uint *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF10D67(param_1,param_2 & 0xff);
 if ((bVar1) && ((DAT_00008d5d & 0x80) == 0)) {
  DAT_00008d59 = DAT_00008d59 + -1;
 }
 return;
}

/* @@ 0xFFF10DB6 sub_FFF10DB6 | 3B | ghidra | callers(30): sub_FFF0F487, sub_FFF0F7FF, sub_FFF0F811, sub_FFF0F85A, sub_FFF0FBD1 */
undefined1 sub_FFF10DB6(undefined1 param_1)
{
 return param_1;
}

/* @@ 0xFFF10DB9 sub_FFF10DB9 | 53B | ghidra | callers(30): sub_FFF0F487, sub_FFF0F7FF, sub_FFF0F811, sub_FFF0F85A, sub_FFF0FBD1 */
void sub_FFF10DB9(byte param_1)
{
 if ((DAT_00008d58 & 0x80) != 0) {
  param_1 = 1;
 }
 if (param_1 != DAT_00008d5b) {
  DAT_00008d5c = param_1 >> 1;
  if ((DAT_00008d5c != 0) && ((DAT_00008d5d & 0x80) != 0)) {
   DAT_00008d5c = DAT_00008d5c - 1;
  }
  DAT_00008d5b = param_1;
 }
 return;
}

/* @@ 0xFFF10DEE sub_FFF10DEE | 132B | ghidra | callers(30): sub_FFF0F487, sub_FFF0F7FF, sub_FFF0F811, sub_FFF0F85A, sub_FFF0FBD1 */
uint sub_FFF10DEE(void)
{
 uint uVar1;
 uint uVar2;
 byte bVar4;
 byte bVar5;
 uint uVar3;
 uint uVar6;
 if ((DAT_00008d5d & 0x80) == 0) {
  uVar1 = (uint)DAT_00008d5b;
  uVar2 = ((uint)DAT_00008d59 + (uVar1 - 1)) - (uint)DAT_00008d5c;
  uVar6 = uVar2 & 0xff;
  uVar3 = uVar6;
  if (uVar1 != 0) {
   uVar3 = uVar6 / uVar1;
  }
  DAT_00008d5c = (char)(uVar1 - 1) - ((char)uVar2 - (char)uVar3 * DAT_00008d5b);
  if (uVar1 != 0) {
   uVar6 = uVar6 / uVar1;
  }
 }
 else {
  bVar4 = DAT_00008d59 + DAT_00008d5c;
  uVar6 = (uint)bVar4;
  uVar1 = (uint)DAT_00008d5b;
  bVar5 = bVar4;
  if (uVar1 != 0) {
   bVar5 = bVar4 / DAT_00008d5b;
  }
  if (uVar1 != 0) {
   uVar6 = uVar6 / uVar1;
  }
  DAT_00008d5c = bVar4 - bVar5 * DAT_00008d5b;
 }
 DAT_00008d59 = (byte)uVar6;
 if (uVar6 != 0) {
  sub_FFF0A067();
  sub_FFF05D70();
 }
 DAT_00008d60 = 0;
 return uVar6;
}

/* @@ 0xFFF10E72 sub_FFF10E72 | 14B | ghidra | callers(2): sub_FFF0F95F, sub_FFF10B63 */
int sub_FFF10E72(int param_1)
{
 return (uint)DAT_00008d59 * param_1;
}

/* @@ 0xFFF10E80 sub_FFF10E80 | 14B | ghidra | callers(0):  */
bool sub_FFF10E80(void)
{
 return (DAT_00008d5d & 0x80) != 0;
}

/* @@ 0xFFF10E8E sub_FFF10E8E | 50B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF10E8E(void)
{
 undefined1 *puVar1;
 int iVar2;
 _DAT_00000410 = 0x10000;
 puVar1 = &DAT_00000414;
 for (iVar2 = 1; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000415;
 for (iVar2 = 1; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00000418 = 0;
 DAT_0000041c = 0;
 DAT_00000428 = 0;
 return;
}

/* @@ 0xFFF10EC0 sub_FFF10EC0 | 9B | ghidra | callers(19): sub_FFF0F487, sub_FFF107BA, sub_FFF10F2B, sub_FFF122E3, sub_FFF123AE */
undefined1 sub_FFF10EC0(void)
{
 return DAT_00000410;
}

/* @@ 0xFFF10EC9 sub_FFF10EC9 | 37B | ghidra | callers(3): sub_FFF3698E, sub_FFF3A24B, sub_FFF423C3 */
undefined4 sub_FFF10EC9(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00000410 != 0) && (1 < (byte)(&DAT_fff7dedc)[(uint)DAT_00000410 * 0x10] >> 6)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF10EEE sub_FFF10EEE | 22B | ghidra | callers(3): sub_FFF110E6, sub_FFF11F21, sub_FFF3BEEE */
undefined4 sub_FFF10EEE(void)
{
 if ((DAT_00000410 == '\0') || (DAT_00000412 == 0)) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF10F04 sub_FFF10F04 | 24B | ghidra | callers(2): sub_FFF107BA, sub_FFF1E125 */
bool sub_FFF10F04(void)
{
 return ((&DAT_fff7dedc)[(uint)DAT_00000410 * 0x10] & 0x10) != 0;
}

/* @@ 0xFFF10F1C sub_FFF10F1C | 15B | ghidra | callers(1): sub_FFF6A9F6 */
bool sub_FFF10F1C(void)
{
 return (DAT_00000415 & 0x80) != 0;
}

/* @@ 0xFFF10F2B sub_FFF10F2B | 24B | ghidra | callers(1): sub_FFF1E125 */
undefined4 sub_FFF10F2B(void)
{
 char cVar1;
 bool bVar2;
 undefined4 uVar3;
 cVar1 = sub_FFF10EC0();
 uVar3 = 0;
 if ((cVar1 == '\x05') && (bVar2 = sub_FFF5322B(), bVar2)) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF10F43 sub_FFF10F43 | 42B | ghidra | callers(2): sub_FFF10F6D, sub_FFF10FAE */
void sub_FFF10F43(byte param_1)
{
 DAT_00000410 = param_1;
 sub_FFF373DE();
 sub_FFF11A3B();
 if (*(code **)(&DAT_fff7dee8 + (uint)param_1 * 0x10) != (code *)0x0) {
  (**(code **)(&DAT_fff7dee8 + (uint)param_1 * 0x10))();
 }
 return;
}

/* @@ 0xFFF10F6D sub_FFF10F6D | 65B | ghidra | callers(52): sub_FFF1118A, sub_FFF200DD, sub_FFF20125, sub_FFF20166, sub_FFF20431 */
void sub_FFF10F6D(byte param_1,undefined4 param_2,undefined4 param_3,uint param_4)
{
 sub_FFF10F43(param_1);
 if ((param_4 & 1) == 0) {
  DAT_00000415 = DAT_00000415 & 0xdf;
 }
 else {
  DAT_00000415 = DAT_00000415 | 0x20;
 }
 if (((&DAT_fff7dedc)[(uint)param_1 * 0x10] & 0x20) == 0) {
  DAT_00000415 = DAT_00000415 & 0x3f;
 }
 else {
  DAT_00000415 = DAT_00000415 & 0x7f | 0x40;
 }
 DAT_00000418 = param_2;
 DAT_0000041c = param_3;
 DAT_00000412 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF10FAE sub_FFF10FAE | 119B | ghidra | callers(56): sub_FFF0C94B, sub_FFF1118A, sub_FFF1FD72, sub_FFF2C74E, sub_FFF2C904 */
void sub_FFF10FAE(byte param_1,char param_2,undefined4 param_3)
{
 char cVar1;
 cVar1 = sub_FFF2BE7B();
 sub_FFF10F43(param_1);
 if (param_2 == '\0') {
  DAT_00000412 = 0;
 }
 else {
  DAT_00000412 = *(undefined2 *)
          (&DAT_fff7dede + (uint)param_1 * 0x10 + (uint)(cVar1 == '\x01') * 2);
  DAT_00003704 = 0;
 }
 DAT_00000415 = DAT_00000415 & 0x5f | 0x40;
 DAT_00000418 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 DAT_0000041c = param_3;
 return;
}

/* @@ 0xFFF11025 sub_FFF11025 | 11B | ghidra | callers(9): sub_FFF0D3B1, sub_FFF21FFB, sub_FFF349DA, sub_FFF68F3A, sub_FFF68F7F */
void sub_FFF11025(undefined1 param_1,undefined4 param_2)
{
 DAT_00000420 = param_1;
 DAT_00000424 = param_2;
 return;
}

/* @@ 0xFFF11030 sub_FFF11030 | 9B | ghidra | callers(2): sub_FFF69000, sub_FFF69067 */
void sub_FFF11030(undefined4 param_1)
{
 DAT_00000428 = param_1;
 return;
}

/* @@ 0xFFF11039 sub_FFF11039 | 21B | ghidra | callers(7): sub_FFF1104E, sub_FFF1117C, sub_FFF111CA, sub_FFF34991, sub_FFF349BE */
void sub_FFF11039(void)
{
 DAT_00000410 = 0;
 DAT_00000418 = 0;
 DAT_0000041c = 0;
 DAT_00000415 = DAT_00000415 & 0x3f;
 return;
}

/* @@ 0xFFF1104E sub_FFF1104E | 73B | ghidra | callers(19): sub_FFF08DD6, sub_FFF0911D, sub_FFF0A0F0, sub_FFF0BBF7, sub_FFF0C94B */
undefined1 sub_FFF1104E(void)
{
 byte bVar1;
 int iVar2;
 undefined1 local_4 [4];
 local_4[0] = 1;
 if (DAT_00000410 == '\0') {
  return 1;
 }
 bVar1 = DAT_00000415 | 0x80;
 iVar2 = 2;
 if ((DAT_00000415 & 0x20) == 0) {
  DAT_00000415 = bVar1;
  if (DAT_0000041c == (code *)0x0) goto LAB_fff11085;
  iVar2 = (*DAT_0000041c)(local_4);
 }
 else {
  DAT_00000415 = bVar1;
  if (DAT_00000418 == (code *)0x0) goto LAB_fff11085;
  iVar2 = (*DAT_00000418)(local_4);
 }
LAB_fff11085:
 if (iVar2 != 3) {
  sub_FFF11039();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return local_4[0];
}

/* @@ 0xFFF11097 sub_FFF11097 | 79B | ghidra | callers(2): sub_FFF0BDAD, sub_FFF21A70 */
uint sub_FFF11097(uint param_1)
{
 uint uVar1;
 byte bVar2;
 uVar1 = (uint)DAT_00000410;
 if (uVar1 != 0) {
  if ((param_1 & 0xff) == 0) {
   if (1 < (byte)(&DAT_fff7dedc)[uVar1 * 0x10] >> 6) {
LAB_fff110e2:
    bVar2 = sub_FFF1104E();
    return (uint)bVar2;
   }
  }
  else if (((((param_1 & 0xff) == 1) && ((DAT_0000d3be & 0x40) != 0)) && (DAT_0000c0d9 == 0x83))
      && (uVar1 == 1)) goto LAB_fff110e2;
 }
 return param_1;
}

/* @@ 0xFFF110E6 sub_FFF110E6 | 358B | ghidra | callers(1): sub_FFF28C7C */
uint sub_FFF110E6(void)
{
 uint uVar1;
 byte bVar2;
 uVar1 = sub_FFF10EEE();
 if ((uVar1 != 0) && (DAT_00000412 < DAT_00003704)) {
  bVar2 = sub_FFF1104E();
  uVar1 = (uint)bVar2;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 if ((DAT_00000410 == '\0') || (DAT_00000410 != ']')) {
  return uVar1;
 }
 uVar1 = sub_FFF118FE();
 return uVar1;
}

/* @@ 0xFFF1111F sub_FFF1111F | 93B | ghidra | callers(1): sub_FFF23B01 */
undefined1 sub_FFF1111F(char param_1,undefined1 *param_2)
{
 int iVar1;
 undefined1 local_8 [4];
 if (param_1 == '\x02') {
  DAT_00000415 = DAT_00000415 | 0x80;
 }
 else {
  DAT_00000415 = DAT_00000415 & 0x7f;
 }
 iVar1 = 2;
 local_8[0] = 1;
 DAT_00000411 = param_1;
 if (((DAT_00000415 & 0x40) == 0) && (param_1 == '\0')) {
  if (DAT_00000418 != (code *)0x0) {
   iVar1 = (*DAT_00000418)(local_8);
  }
 }
 else if (DAT_0000041c != (code *)0x0) {
  iVar1 = (*DAT_0000041c)(local_8);
 }
 if (iVar1 != 1) {
  if ((((iVar1 == 2) || (iVar1 == 4)) || (iVar1 == 5)) || (iVar1 == 3)) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  else {
   local_8[0] = 0;
  }
 }
 *param_2 = (char)iVar1;
 return local_8[0];
}

/* @@ 0xFFF1117C sub_FFF1117C | 14B | ghidra | callers(0):  */
undefined4 sub_FFF1117C(void)
{
 sub_FFF11039();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF1118A sub_FFF1118A | 64B | ghidra | callers(0):  */
undefined4 sub_FFF1118A(void)
{
 char cVar1;
 if (((DAT_00000420 == 0x59) || (DAT_00000420 == 0x58)) || (DAT_00000420 == 0x56)) {
  cVar1 = '\0';
 }
 else {
  if (DAT_00000420 != 0x15) {
   if (DAT_00000420 != 0) {
    sub_FFF10F6D(DAT_00000420,DAT_00000424,0,0);
   }
   goto LAB_fff111bf;
  }
  cVar1 = '\x01';
 }
 sub_FFF10FAE(DAT_00000420,cVar1,0);
LAB_fff111bf:
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF111CA sub_FFF111CA | 27B | ghidra | callers(0):  */
undefined4 sub_FFF111CA(void)
{
 sub_FFF11039();
 if (DAT_00000428 != (code *)0x0) {
  (*DAT_00000428)();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF111E5 sub_FFF111E5 | 3B | ghidra | callers(2): sub_FFF107BA, sub_FFF23AAD */
undefined1 sub_FFF111E5(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF1104E();
 return uVar1;
}

/* @@ 0xFFF111E8 sub_FFF111E8 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF111E8(undefined1 *param_1)
{
 *param_1 = 4;
 return 2;
}

/* @@ 0xFFF111EE sub_FFF111EE | 151B | ghidra | callers(0):  */
void sub_FFF111EE(void)
{
 byte bVar1;
 bVar1 = (&DAT_fff7dee2)[(uint)DAT_00000410 * 0x10];
 if (bVar1 < 0x1e) {
  DAT_0000b50c = 1;
 }
 else if (bVar1 < 0x50) {
  if ((byte)(&DAT_fff7dedc)[(uint)DAT_00000410 * 0x10] >> 6 == 1) {
   DAT_0000b50c = 2;
  }
  else {
   DAT_0000b50c = 4;
   if ((byte)(&DAT_fff7dedc)[(uint)DAT_00000410 * 0x10] >> 6 == 2) {
    DAT_0000b50c = 3;
   }
  }
 }
 else {
  DAT_0000b50c = 5;
  if ((0x53 < bVar1) && (DAT_0000b50c = 7, bVar1 == 0x54)) {
   DAT_0000b50c = 6;
  }
 }
 DAT_0000b50d = bVar1;
 sub_FFF2501F(3,&DAT_0000b50e);
 if (*(code **)(&DAT_fff7dee4 + (uint)DAT_00000410 * 0x10) != (code *)0x0) {
  (**(code **)(&DAT_fff7dee4 + (uint)DAT_00000410 * 0x10))();
 }
 if (bVar1 == 0x55) {
  sub_FFF123AE();
 }
 return;
}

/* @@ 0xFFF11285 sub_FFF11285 | 45B | ghidra | callers(0):  */
void sub_FFF11285(void)
{
 if ((DAT_00011ad4 & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0x7f;
 }
 else {
  DAT_00000414 = DAT_00000414 | 0x80;
 }
 if ((DAT_0000c3ed & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0xdf;
 }
 else {
  DAT_00000414 = DAT_00000414 | 0x20;
 }
 if ((DAT_0000c3ee & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0xef;
 }
 else {
  DAT_00000414 = DAT_00000414 | 0x10;
 }
 if ((DAT_0000c430 & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0xfb;
 }
 else {
  DAT_00000414 = DAT_00000414 | 4;
 }
 return;
}

/* @@ 0xFFF112B2 sub_FFF112B2 | 35B | ghidra | callers(0):  */
void sub_FFF112B2(void)
{
 if ((DAT_0000c3ed & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0x1f;
 }
 else {
  DAT_00000414 = DAT_00000414 & 0x3f | 0x20;
 }
 if ((DAT_0000c3ee & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0xef;
 }
 else {
  DAT_00000414 = DAT_00000414 | 0x10;
 }
 DAT_00000414 = DAT_00000414 & 0xfb;
 return;
}

/* @@ 0xFFF112D5 sub_FFF112D5 | 27B | ghidra | callers(0):  */
void sub_FFF112D5(void)
{
 if ((DAT_0000c430 & 1) == 0) {
  DAT_00000414 = DAT_00000414 & 0xb;
 }
 else {
  DAT_00000414 = DAT_00000414 & 0xf | 4;
 }
 return;
}

/* @@ 0xFFF112F0 sub_FFF112F0 | 15B | ghidra | callers(0):  */
void sub_FFF112F0(void)
{
 DAT_0000b50f = DAT_00000414;
 return;
}

/* @@ 0xFFF112FF sub_FFF112FF | 26B | ghidra | callers(0):  */
void sub_FFF112FF(void)
{
 uint uVar1;
 uVar1 = sub_FFF5D613();
 DAT_0000b50f = (char)((int)(uVar1 * 0x96) / 0xff);
 return;
}

/* @@ 0xFFF11319 sub_FFF11319 | 47B | ghidra | callers(0):  */
void sub_FFF11319(void)
{
 DAT_0000b50f = (char)(((uint)DAT_00002c30 * 0x96) / 0xef9);
 return;
}

/* @@ 0xFFF11348 sub_FFF11348 | 117B | ghidra | callers(0):  */
void sub_FFF11348(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 if (DAT_00008ac0 == '\x02') {
  iVar2 = 0x6c6;
 }
 else {
  iVar2 = 0xefa;
 }
 uVar1 = iVar2 - 1U & 0xffff;
 uVar3 = (uint)DAT_00002c30 * 0x96;
 if (uVar1 != 0 && (uVar1 != 0x80000000 || uVar3 != 0xffffffff)) {
  uVar3 = uVar3 / uVar1;
 }
 DAT_0000b50f = (char)uVar3;
 return;
}

/* @@ 0xFFF113BD sub_FFF113BD | 48B | ghidra | callers(1): sub_FFF11420 */
void sub_FFF113BD(int param_1,byte *param_2,uint param_3)
{
 byte bVar1;
 int iVar2;
 for (iVar2 = 0; iVar2 < (int)(param_3 & 0xff); iVar2 = iVar2 + 1) {
  bVar1 = *param_2;
  if ((((bVar1 < 0x30) || (0x39 < bVar1)) && (bVar1 != 0xf)) &&
   ((bVar1 != 0x2d && (bVar1 != 0x3a)))) {
   *(byte *)(param_1 + iVar2) = bVar1;
  }
  else {
   *(byte *)(param_1 + iVar2) = 4;
  }
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF113ED sub_FFF113ED | 51B | ghidra | callers(2): sub_FFF122E3, sub_FFF123AE */
uint sub_FFF113ED(void)
{
 uint uVar1;
 if ((DAT_00008d73 & 7) == 1) {
  uVar1 = (uint)DAT_0000b562 + (uint)DAT_0000b554;
  uVar1 = (uint)(0x21 < uVar1) * 0x21 + (0x21 >= uVar1) * uVar1 + 1;
 }
 else {
  uVar1 = 0;
  if ((DAT_00008d73 & 7) == 3) {
   uVar1 = DAT_0000b554 + 1;
  }
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF11420 sub_FFF11420 | 877B | ghidra | callers(0):  */
void sub_FFF11420(void)
{
 bool bVar1;
 bool bVar5;
 undefined1 *puVar2;
 byte *pbVar3;
 uint uVar4;
 byte *pbVar6;
 undefined1 *puVar7;
 int iVar8;
 byte bVar10;
 uint uVar9;
 undefined2 uVar11;
 byte local_70 [4];
 undefined *local_6c;
 byte abStack_68 [4];
 byte local_64 [20];
 byte abStack_50 [4];
 undefined1 auStack_4c [8];
 undefined1 local_44;
 undefined4 local_43;
 byte local_3c [20];
 undefined1 *local_28;
 byte *local_24;
 bVar5 = sub_FFF54DC9();
 puVar2 = &DAT_0000b511;
 for (iVar8 = 10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b51b;
 for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b526;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b52e;
 for (iVar8 = 7; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b535;
 for (iVar8 = 10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b555;
 local_28 = &DAT_0000b555;
 for (iVar8 = 0xd; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b540;
 local_24 = &DAT_0000b540;
 for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b540;
 for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 if (bVar5) {
  sub_FFF54932(&local_6c,local_70);
  if (local_6c == (undefined *)0x0) {
   bVar1 = true;
   local_70[0] = 0;
   goto LAB_fff114b3;
  }
 }
 else {
  local_6c = (undefined *)((int)&vec_Reset + 3);
  local_70[0] = 0xff;
 }
 bVar1 = false;
LAB_fff114b3:
 if ((!bVar5) || (uVar9 = (uint)local_70[0], uVar9 == 0xff)) {
  DAT_0000b510 = 0;
  DAT_0000b50f = DAT_0000b50f & 0x8f | 0x80;
 }
 else {
  if (bVar1) {
   bVar10 = DAT_0000b50f & 0xcf | 0xa0;
  }
  else {
   bVar10 = DAT_0000b50f & 0xcf | 0x90;
  }
  DAT_0000b50f = bVar10 | 0x40;
  if (DAT_0000c412 == '\x02') {
   uVar4 = uVar9 + 8;
   if (7 < uVar9) {
    uVar4 = uVar9 - 8;
   }
   DAT_0000b510 = (byte)((uVar4 & 0xf) << 4) | 8;
  }
  else if (DAT_0000c412 == '\0') {
   bVar10 = 0;
   if (uVar9 != 0) {
    bVar10 = 0x10 - local_70[0];
   }
   DAT_0000b510 = bVar10 & 0xf;
  }
  else {
   DAT_0000b510 = (byte)((uVar9 & 0xf) << 4);
  }
 }
 sub_FFF4A428((char *)abStack_68,&DAT_00000c28);
 pbVar3 = local_64;
 for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = 0x20;
  pbVar3 = pbVar3 + 1;
 }
 sub_FFF2F9C5((char *)local_64,abStack_68,DAT_0000c34d);
 pbVar3 = &DAT_0000b511;
 pbVar6 = local_64;
 for (iVar8 = 10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = *pbVar6;
  pbVar3 = pbVar3 + 1;
  pbVar6 = pbVar6 + 1;
 }
 sub_FFF4A49F((char *)abStack_50,&DAT_00000c31);
 pbVar3 = local_64;
 for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = 0x20;
  pbVar3 = pbVar3 + 1;
 }
 sub_FFF2FA3C(local_64,abStack_50,DAT_0000c34d);
 pbVar3 = &DAT_0000b51b;
 pbVar6 = local_64;
 for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = *pbVar6;
  pbVar3 = pbVar3 + 1;
  pbVar6 = pbVar6 + 1;
 }
 pbVar3 = local_64;
 for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = 0x20;
  pbVar3 = pbVar3 + 1;
 }
 uVar11 = 0x15e0;
 sub_FFF2FE66((char *)local_64,DAT_00000c40,DAT_0000c34e,'\x01');
 pbVar3 = &DAT_0000b526;
 pbVar6 = local_64;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = *pbVar6;
  pbVar3 = pbVar3 + 1;
  pbVar6 = pbVar6 + 1;
 }
 uVar4 = sub_FFF2FB0D((char *)local_64,local_6c,bVar5,DAT_0000c34e,CONCAT22(0x101,uVar11));
 uVar9 = 7;
 if (uVar4 < 7) {
  uVar9 = uVar4;
 }
 pbVar3 = &DAT_0000b52e;
 pbVar6 = local_64;
 for (; uVar9 != 0; uVar9 = uVar9 - 1) {
  *pbVar3 = *pbVar6;
  pbVar3 = pbVar3 + 1;
  pbVar6 = pbVar6 + 1;
 }
 pbVar3 = local_64;
 for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pbVar3 = 0x20;
  pbVar3 = pbVar3 + 1;
 }
 sub_FFF2FFAD((char *)local_64,0xc3b);
 if ((DAT_00008d73 & 8) == 0) {
  sub_FFF113BD(0xb535,local_64,10);
 }
 else {
  pbVar3 = &DAT_0000b535;
  pbVar6 = local_64;
  for (iVar8 = 10; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pbVar3 = *pbVar6;
   pbVar3 = pbVar3 + 1;
   pbVar6 = pbVar6 + 1;
  }
 }
 if ((DAT_00008d73 & 7) == 3) {
  pbVar3 = local_64;
  for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pbVar3 = 0x20;
   pbVar3 = pbVar3 + 1;
  }
  pbVar3 = local_64;
  pbVar6 = &DAT_00000c50;
  for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pbVar3 = *pbVar6;
   pbVar3 = pbVar3 + 1;
   pbVar6 = pbVar6 + 1;
  }
  uVar9 = 0;
  do {
   if (local_64[uVar9] != 0) break;
   uVar9 = uVar9 + 1 & 0xff;
  } while (uVar9 < 0x14);
  uVar4 = 0;
  if (uVar9 != 0x14) {
   uVar4 = sub_FFF1B387((int)local_64,0x14,DAT_0000c336);
  }
  pbVar3 = local_64;
  uVar9 = 0x14;
  DAT_0000b53f = DAT_0000b53f & 0x1f | 0x60;
  if (uVar4 < 0x14) {
   uVar9 = uVar4;
  }
  pbVar6 = local_24;
  for (; uVar9 != 0; uVar9 = uVar9 - 1) {
   *pbVar6 = *pbVar3;
   pbVar6 = pbVar6 + 1;
   pbVar3 = pbVar3 + 1;
  }
  DAT_0000b554 = (undefined1)uVar4;
 }
 else {
  puVar2 = auStack_4c;
  for (iVar8 = 0xd; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  pbVar3 = local_3c;
  for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pbVar3 = 0x20;
   pbVar3 = pbVar3 + 1;
  }
  puVar2 = auStack_4c;
  puVar7 = &DAT_00000c44;
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = *puVar7;
   puVar2 = puVar2 + 1;
   puVar7 = puVar7 + 1;
  }
  bVar5 = sub_FFF26150(0xc4c,4);
  if (!bVar5) {
   local_44 = 0x2f;
   local_43 = DAT_00000c4c;
  }
  bVar5 = sub_FFF26150(0x8d62,0x10);
  if (!bVar5) {
   uVar4 = sub_FFF1B387(0x8d62,0x10,DAT_0000c336);
   local_3c[0] = 0x28;
   pbVar3 = local_3c;
   pbVar6 = &DAT_00008d62;
   for (uVar9 = uVar4; pbVar3 = pbVar3 + 1, uVar9 != 0; uVar9 = uVar9 - 1) {
    *pbVar3 = *pbVar6;
    pbVar6 = pbVar6 + 1;
   }
   local_3c[uVar4 + 1] = 0x29;
  }
  DAT_0000b53f = DAT_0000b53f & 0x1f | 0x40;
  puVar7 = auStack_4c;
  puVar2 = local_28;
  for (iVar8 = 0xd; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = *puVar7;
   puVar2 = puVar2 + 1;
   puVar7 = puVar7 + 1;
  }
  uVar9 = sub_FFF1B387((int)auStack_4c,0xd,DAT_0000c336);
  DAT_0000b562 = (undefined1)uVar9;
  pbVar6 = local_3c;
  pbVar3 = local_24;
  for (iVar8 = 0x14; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pbVar3 = *pbVar6;
   pbVar3 = pbVar3 + 1;
   pbVar6 = pbVar6 + 1;
  }
  uVar9 = sub_FFF1B387((int)local_3c,0x14,DAT_0000c336);
  DAT_0000b554 = (undefined1)uVar9;
 }
 if ((DAT_00008d73 & 7) == 4) {
  DAT_0000b563 = 0;
  return;
 }
 DAT_0000b563 = sub_FFF123AE();
 return;
}

/* @@ 0xFFF1178D sub_FFF1178D | 343B | ghidra | callers(2): sub_FFF118E4, sub_FFF118E9 */
void sub_FFF1178D(char param_1)
{
 undefined1 *puVar1;
 uint uVar2;
 int iVar3;
 undefined2 uVar4;
 char acStack_20 [4];
 char acStack_1c [4];
 byte local_18;
 byte local_17;
 byte local_16;
 byte local_14;
 byte local_13;
 byte local_12;
 byte local_10;
 byte local_f;
 undefined1 local_e;
 undefined1 local_d;
 byte local_c;
 undefined1 local_b;
 undefined1 local_a;
 byte local_8;
 undefined1 local_7;
 undefined1 local_6;
 undefined1 local_5;
 sub_FFF4A428(acStack_20,&DAT_00000c28);
 sub_FFF4A49F(acStack_1c,&DAT_00000c31);
 sub_FFF548F6((undefined4 *)acStack_20,(undefined4 *)acStack_1c);
 sub_FFF54CBF(1);
 if (param_1 != '\0') {
  sub_FFF5498B();
  puVar1 = &DAT_00008d62;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  sub_FFF4F944(&DAT_00000c44);
  DAT_00008d72 = 1;
  sub_FFF395DA(&local_18);
  uVar2 = sub_FFF1A958((uint)local_16);
  local_10 = (byte)uVar2;
  uVar2 = sub_FFF1A958((uint)local_14);
  local_f = (byte)uVar2;
  uVar2 = sub_FFF1A958((uint)local_13);
  local_e = (undefined1)uVar2;
  uVar2 = sub_FFF1A958((uint)local_12);
  local_d = (undefined1)uVar2;
  local_c = local_10;
  uVar2 = sub_FFF1A958((uint)local_17);
  local_b = (undefined1)uVar2;
  uVar4 = 0x1821;
  uVar2 = sub_FFF1A958((uint)local_18);
  local_a = (undefined1)uVar2;
  sub_FFF5CB18(&local_c,&local_f,&local_c,&local_f,CONCAT22(DAT_0000c338 * -5,uVar4));
  local_10 = local_c;
  if (DAT_00000c3b == 0xff) {
   local_8 = 0xff;
  }
  else {
   uVar2 = sub_FFF1A958((uint)DAT_00000c3b);
   local_8 = (byte)uVar2;
  }
  if (DAT_00000c3c == 0xff) {
   local_7 = 0xff;
  }
  else {
   uVar2 = sub_FFF1A958((uint)DAT_00000c3c);
   local_7 = (undefined1)uVar2;
  }
  if (DAT_00000c3d == 0xff) {
   local_6 = 0xff;
  }
  else {
   uVar2 = sub_FFF1A958((uint)DAT_00000c3d);
   local_6 = (undefined1)uVar2;
  }
  if (DAT_00000c3e == 0xff) {
   local_5 = 0xff;
  }
  else {
   uVar2 = sub_FFF1A958((uint)DAT_00000c3e);
   local_5 = (undefined1)uVar2;
  }
  iVar3 = sub_FFF4ABD3(&local_10,&local_8);
  if ((iVar3 < 0x79) && ((-0x78 < iVar3 || (local_8 < 0x20)))) {
   DAT_00008d73 = DAT_00008d73 & 0xf | 8;
  }
  else {
   DAT_00008d73 = DAT_00008d73 & 0xf | 0x58;
   DAT_0000da5c = 0;
  }
  DAT_00008d73 = DAT_00008d73 & 0xf8;
  sub_FFF122E3();
 }
 return;
}

/* @@ 0xFFF118E4 sub_FFF118E4 | 5B | ghidra | callers(0):  */
void sub_FFF118E4(void)
{
 sub_FFF1178D('\x01');
 return;
}

/* @@ 0xFFF118E9 sub_FFF118E9 | 9B | ghidra | callers(1): sub_FFF46A7B */
void sub_FFF118E9(void)
{
 sub_FFF1178D('\0');
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF118F2 sub_FFF118F2 | 12B | ghidra | callers(0):  */
undefined4 sub_FFF118F2(undefined1 *param_1)
{
 *param_1 = 4;
 sub_FFF54CBF(0);
 return 2;
}

/* @@ 0xFFF118FE sub_FFF118FE | 301B | ghidra | callers(0):  */
undefined4 sub_FFF118FE(void)
{
 undefined4 in_R1;
 bool bVar2;
 undefined4 uVar1;
 byte bVar3;
 char local_10;
 if (DAT_00008d72 != '\0') {
  in_R1 = sub_FFF4FAAD();
  local_10 = (char)((uint)in_R1 >> 0x18);
  if ((local_10 != '\0') && (DAT_00008d72 = '\0', local_10 == '\x01')) {
   sub_FFF4FAB6(&DAT_00008d62);
   if ((DAT_00008d73 & 7) == 1) {
    sub_FFF12323();
   }
   in_R1 = sub_FFF4DE08();
  }
 }
 if ((DAT_00008d73 & 0xf0) != 0) {
  bVar2 = (DAT_00008d73 & 8) == 0;
  bVar3 = 0x40;
  if (bVar2) {
   bVar3 = 0x24;
  }
  if (bVar3 <= DAT_0000da5c) {
   if (bVar2) {
    DAT_00008d73 = DAT_00008d73 | 8;
   }
   else {
    DAT_00008d73 = DAT_00008d73 & 0xf7;
   }
   DAT_0000da5c = 0;
   in_R1 = sub_FFF4DE08();
   if ((DAT_00008d73 & 8) != 0) {
    DAT_00008d73 = DAT_00008d73 & 0xf | ((DAT_00008d73 >> 4) - 1) * '\x10';
   }
  }
 }
 bVar3 = DAT_00008d73 & 7;
 if (bVar3 == 4) {
  return in_R1;
 }
 do {
  if (bVar3 == 0) {
   bVar2 = sub_FFF57A78(&DAT_00000c44);
   if (!bVar2) {
LAB_fff11a08:
    DAT_00008d73 = DAT_00008d73 & 0xf8 | (DAT_00008d73 & 7) + 1 & 7;
    uVar1 = sub_FFF4DE08();
    return uVar1;
   }
   DAT_00008d73 = DAT_00008d73 & 0xf8 | 2;
  }
  else if ((bVar3 == 1) || (bVar3 == 3)) {
   sub_FFF1232C();
   bVar2 = sub_FFF1236F();
   if (!bVar2) {
    return 0;
   }
   DAT_00008d73 = DAT_00008d73 & 0xf8 | (DAT_00008d73 & 7) + 1 & 7;
  }
  else {
   if (bVar3 != 2) {
    uVar1 = sub_FFF123AC();
    return uVar1;
   }
   bVar2 = sub_FFF57AF7(&DAT_00000c50);
   if (!bVar2) {
    sub_FFF122E3();
    goto LAB_fff11a08;
   }
   DAT_00008d73 = DAT_00008d73 & 0xf8 | 4;
  }
  bVar3 = DAT_00008d73 & 7;
 } while( true );
}

/* @@ 0xFFF11A2B sub_FFF11A2B | 16B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF11A2B(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00002c36;
 for (iVar2 = 0x8c; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 sub_FFF122CA();
 return;
}

/* @@ 0xFFF11A3B sub_FFF11A3B | 47B | ghidra | callers(25): sub_FFF0FBFC, sub_FFF0FC3C, sub_FFF0FF15, sub_FFF0FFC5, sub_FFF10000 */
void sub_FFF11A3B(void)
{
 if (DAT_00002c38._0_1_ != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 DAT_00002c36 = 0;
 DAT_00002c38._0_1_ = 0;
 DAT_00002c3c = DAT_00002c3c & 0x7f;
 DAT_00002c62 = DAT_00002c62 & 0xef;
 DAT_00002cbf = DAT_00002cbf & 0xbf;
 DAT_00002c86 = DAT_00002c86 & 0x7f;
 DAT_00002c3e = 0;
 return;
}

/* @@ 0xFFF11A6A sub_FFF11A6A | 17B | ghidra | callers(1): sub_FFF11D3E */
void sub_FFF11A6A(void)
{
 DAT_00002c36 = DAT_00002c36 & 0xf7;
 if (DAT_00002c38._0_1_ == '\x01') {
  DAT_00002c3c = DAT_00002c3c | 0x80;
 }
 return;
}

/* @@ 0xFFF11A7B sub_FFF11A7B | 200B | ghidra | callers(4): sub_FFF444B6, sub_FFF4655C, sub_FFF4E38A, sub_FFF4E93D */
void sub_FFF11A7B(byte param_1,byte *param_2)
{
 bool bVar1;
 if (param_1 == 3) {
  if ((DAT_0000c32d != '\0') && (bVar1 = sub_FFF57AF7(&DAT_0000ea56), !bVar1)) {
   DAT_00002c36 = DAT_00002c36 | 0x20;
   sub_FFF11C20();
   goto LAB_fff11b2c;
  }
  DAT_00002c36 = DAT_00002c36 & 0xdf;
 }
 else {
  if (param_1 == 4) {
   DAT_00002c3e = 1;
   DAT_00003706 = 0;
   sub_FFF11BCD();
   goto LAB_fff11b2c;
  }
  if (param_1 == 5) {
   if (DAT_0000c32c != '\0') {
    DAT_00002c36 = DAT_00002c36 & 0x7f | 0x10;
    DAT_00002c3e = 0;
    sub_FFF11B43(param_2);
    goto LAB_fff11b2c;
   }
   DAT_00002c36 = DAT_00002c36 & 0xef;
  }
  else {
   if (param_1 != 2) goto LAB_fff11b2c;
   if (DAT_0000c32f != '\0') {
    DAT_00002c36 = DAT_00002c36 & 0x7f | 0x40;
    DAT_00002c3e = 0;
    sub_FFF11C5D();
    goto LAB_fff11b2c;
   }
   DAT_00002c36 = DAT_00002c36 & 0xbf;
  }
 }
 param_1 = 0;
LAB_fff11b2c:
 if (DAT_00002c38._0_1_ <= param_1) {
  DAT_00002c3c = DAT_00002c3c | 0x80;
 }
 return;
}

/* @@ 0xFFF11B43 sub_FFF11B43 | 138B | ghidra | callers(1): sub_FFF11A7B */
void sub_FFF11B43(byte *param_1)
{
 undefined1 *puVar1;
 bool bVar3;
 uint uVar2;
 int iVar4;
 DAT_00002c62 = DAT_00002c62 & 0xef;
 puVar1 = &DAT_00002c3f;
 for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00002c4d;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_00002c4c = 0;
 DAT_00002c61 = 0;
 bVar3 = sub_FFF57A78(&DAT_0000e9f4);
 if (bVar3) {
  DAT_00002c36 = DAT_00002c36 & 0xef;
  return;
 }
 sub_FFF2800A(&DAT_00002c3f,&DAT_0000e9f4,'\0');
 uVar2 = sub_FFF1B36A(0x2c3f,0xd);
 DAT_00002c62 = DAT_00002c62 | 0x10;
 DAT_00002c4c = (undefined1)uVar2;
 sub_FFF4F81C();
 if ((*param_1 & 0x20) == 0) {
  DAT_00002c62 = DAT_00002c62 & 0x1f | *param_1 & 0xc0;
 }
 else {
  DAT_00002c62 = DAT_00002c62 & 0x3f | *param_1 & 0xc0 | 0x20;
 }
 return;
}

/* @@ 0xFFF11BCD sub_FFF11BCD | 83B | ghidra | callers(1): sub_FFF11A7B */
void sub_FFF11BCD(void)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar1 = &DAT_00002c63;
 for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00002c71;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_00002c85 = 0;
 puVar1 = &DAT_00002c63;
 puVar3 = &DAT_0000ea08;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 uVar2 = sub_FFF1B36A(0x2c63,0xd);
 DAT_00002c86 = DAT_00002c86 | 0x80;
 DAT_00002c70 = (undefined1)uVar2;
 sub_FFF4F8B7();
 return;
}

/* @@ 0xFFF11C20 sub_FFF11C20 | 61B | ghidra | callers(1): sub_FFF11A7B */
void sub_FFF11C20(void)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar1 = &DAT_00002c87;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00002c87;
 puVar3 = &DAT_0000ea56;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF28862(&DAT_00002c87,'\x14');
 uVar2 = sub_FFF1B36A(0x2c87,0x14);
 DAT_00002c9b = (char)uVar2;
 return;
}

/* @@ 0xFFF11C5D sub_FFF11C5D | 216B | ghidra | callers(1): sub_FFF11A7B */
void sub_FFF11C5D(void)
{
 undefined1 *puVar1;
 bool bVar4;
 undefined4 uVar2;
 char cVar5;
 uint uVar3;
 int iVar6;
 char local_20;
 undefined1 auStack_1c [16];
 DAT_00002cbf = DAT_00002cbf & 0xbf;
 puVar1 = &DAT_00002c9c;
 for (iVar6 = 0xd; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00002caa;
 for (iVar6 = 0x14; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_00002cbe = '\0';
 if (DAT_0000c32f != '\x01') {
  DAT_00002cbf = DAT_00002cbf | 0x80;
  sub_FFF2800A(&DAT_00002c9c,&DAT_0000ea22,'\0');
  goto LAB_fff11d27;
 }
 DAT_00002cbf = DAT_00002cbf & 0x7f;
 bVar4 = sub_FFF445DE();
 if (bVar4) {
  sub_FFF44606(&DAT_00002c9c);
 }
 else {
  sub_FFF4E033(&DAT_00002c9c);
  if (DAT_0000bf33 != '\0') goto LAB_fff11d27;
  uVar2 = sub_FFF4F9DB();
  local_20 = (char)((uint)uVar2 >> 0x18);
  if (local_20 != '\0') {
   if (local_20 != '\x03') {
    puVar1 = auStack_1c;
    for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar1 = 0x20;
     puVar1 = puVar1 + 1;
    }
    sub_FFF4F9E4(auStack_1c);
    cVar5 = sub_FFF2BE21();
    uVar3 = sub_FFF1B387((int)auStack_1c,0x10,cVar5);
    if (uVar3 != 0) {
     sub_FFF28039(&DAT_00002caa,auStack_1c,uVar3);
     DAT_00002cbe = (char)uVar3 + '\x02';
    }
   }
   goto LAB_fff11d27;
  }
 }
 DAT_00002cbf = DAT_00002cbf | 0x40;
 sub_FFF4F8D1();
LAB_fff11d27:
 uVar3 = sub_FFF1B36A(0x2c9c,0xd);
 DAT_00002ca9 = (char)uVar3;
 return;
}

/* @@ 0xFFF11D35 sub_FFF11D35 | 9B | ghidra | callers(19): sub_FFF0FBFC, sub_FFF0FC3C, sub_FFF0FF15, sub_FFF0FFC5, sub_FFF10000 */
undefined1 sub_FFF11D35(void)
{
 return DAT_00002c38._0_1_;
}

/* @@ 0xFFF11D3E sub_FFF11D3E | 248B | ghidra | callers(1): sub_FFF24F65 */
void sub_FFF11D3E(void)
{
 char cVar2;
 int iVar1;
 bool bVar3;
 cVar2 = '\0';
 if (((DAT_00002c36 & 0x40) != 0) || (DAT_00002c38._0_1_ == '\x02')) {
  cVar2 = '\x01';
 }
 iVar1 = sub_FFF3BEEE(cVar2);
 if (iVar1 == 0) {
  sub_FFF11A3B();
  return;
 }
 if ((DAT_00002c3e != '\0') && (100 < DAT_00003706)) {
  DAT_00002c36 = DAT_00002c36 | 0x80;
  DAT_00002c3e = '\0';
  DAT_00002c3c = DAT_00002c3c | 0x80;
 }
 bVar3 = sub_FFF44751();
 if (bVar3) {
  if ((DAT_0000d5f2 & 0xf) == 8) {
   bVar3 = (DAT_0000e9e2 & 0x40) != 0;
   if ((bVar3) || ((DAT_0000e9e3 & 1) != 0)) {
    DAT_00002cc0 = '\x01';
   }
   else if (DAT_00002cc0 == '\0') goto LAB_fff11dd6;
   if ((bVar3) || ((DAT_0000e9e3 & 1) != 0)) goto LAB_fff11dd6;
  }
  sub_FFF11A6A();
  DAT_00002cc0 = '\0';
 }
LAB_fff11dd6:
 if ((DAT_00002c3c & 0x80) != 0) goto LAB_fff11e17;
 if (DAT_00002c38._0_1_ == '\0') {
  if (DAT_00002c36 == 0) goto LAB_fff11e17;
 }
 else {
  bVar3 = sub_FFF1236F();
  if (!bVar3) {
   if (DAT_00002c3a == 0) {
    sub_FFF1232C();
   }
   else if (DAT_00002c3a < DAT_00003706) {
    DAT_00002c3a = 0;
   }
   else {
    sub_FFF1237D();
   }
   goto LAB_fff11e17;
  }
  if (DAT_00002c38._0_1_ == '\x01') goto LAB_fff11e17;
 }
 DAT_00002c3c = DAT_00002c3c | 0x80;
LAB_fff11e17:
 if ((DAT_00002c3c & 0x80) != 0) {
  DAT_00002c3c = DAT_00002c3c & 0x7f;
  sub_FFF11F21();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 sub_FFF1208F();
 sub_FFF12159();
 sub_FFF121E0();
 return;
}

/* @@ 0xFFF11E36 sub_FFF11E36 | 235B | ghidra | callers(0):  */
void sub_FFF11E36(void)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = (uint)(byte)DAT_00002c38;
 DAT_0000b573 = 1;
 if (DAT_00002c38._0_1_ == '\x01') {
  DAT_0000b578 = DAT_0000b578 & 0x1f | (&DAT_fff985eb)[uVar1] << 5 | 0x10;
 }
 else {
  DAT_0000b578 = DAT_0000b578 & 0xf | (&DAT_fff985eb)[uVar1] << 5;
 }
 if (uVar1 == 3) {
  puVar2 = &DAT_0000b579;
  puVar3 = &DAT_00002c87;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000b58d = DAT_00002c9b;
 }
 else if (uVar1 == 6) {
  puVar2 = &DAT_0000b58e;
  puVar3 = &DAT_00002c63;
  for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b579;
  puVar3 = &DAT_00002c71;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000b59b = DAT_00002c70;
  DAT_0000b58d = DAT_00002c85;
 }
 else if ((uVar1 == 4) || (uVar1 == 5)) {
  puVar2 = &DAT_0000b58e;
  puVar3 = &DAT_00002c9c;
  for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b579;
  puVar3 = &DAT_00002caa;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000b59b = DAT_00002ca9;
  DAT_0000b58d = DAT_00002cbe;
 }
 else {
  puVar2 = &DAT_0000b58e;
  puVar3 = &DAT_00002c3f;
  for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000b579;
  puVar3 = &DAT_00002c4d;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000b59b = DAT_00002c4c;
  DAT_0000b58d = DAT_00002c61;
 }
 DAT_0000b59c = sub_FFF123AE();
 return;
}

/* @@ 0xFFF11F21 sub_FFF11F21 | 165B | ghidra | callers(1): sub_FFF11D3E */
void sub_FFF11F21(void)
{
 bool bVar2;
 char cVar3;
 int iVar1;
 if ((DAT_00002c36 & 0x40) != 0) {
  DAT_00002c36 = DAT_00002c36 & 0xbf;
  sub_FFF11FC6();
  goto LAB_fff11f8b;
 }
 if ((DAT_00002c36 & 0x10) == 0) {
  if ((DAT_00002c36 & 0x80) != 0) {
   DAT_00002c36 = DAT_00002c36 & 0x7f;
   sub_FFF1204E();
   goto LAB_fff11f8b;
  }
  if ((DAT_00002c36 & 0x20) != 0) {
   DAT_00002c36 = DAT_00002c36 & 0xdf;
   sub_FFF12066();
   goto LAB_fff11f8b;
  }
  if ((DAT_00002c36 & 8) == 0) {
   DAT_00002c38._0_1_ = '\0';
   goto LAB_fff11f8b;
  }
  bVar2 = sub_FFF44751();
  if (((bVar2) && ((DAT_0000e9e2 & 0x40) == 0)) && ((DAT_0000e9e3 & 1) == 0)) {
   DAT_00002c36 = DAT_00002c36 & 0xf7;
   goto LAB_fff11f8b;
  }
  cVar3 = '\x01';
 }
 else {
  DAT_00002c36 = DAT_00002c36 & 0xe7;
  cVar3 = '\0';
 }
 sub_FFF11FE7(cVar3);
LAB_fff11f8b:
 if (DAT_00002c38._0_1_ != '\0') {
  iVar1 = sub_FFF10EEE();
  if (iVar1 != 0) {
   sub_FFF1104E();
  }
  if (DAT_00002c38._0_1_ == '\x01') {
   sub_FFF123AC();
  }
  else {
   sub_FFF122E3();
  }
  if (DAT_0000c330 == '\0') {
   DAT_00002c3a = DAT_00002c3a << 1;
   return;
  }
 }
 return;
}

/* @@ 0xFFF11FC6 sub_FFF11FC6 | 33B | ghidra | callers(1): sub_FFF11F21 */
void sub_FFF11FC6(void)
{
 if ((DAT_00002cbf & 0x80) == 0) {
  DAT_00002c38._1_1_ = 4;
 }
 else {
  DAT_00002c38._1_1_ = 5;
 }
 DAT_00002c38._0_1_ = 2;
 DAT_00002c3a = 200;
 DAT_00003706 = 0;
 return;
}

/* @@ 0xFFF11FE7 sub_FFF11FE7 | 103B | ghidra | callers(1): sub_FFF11F21 */
void sub_FFF11FE7(char param_1)
{
 byte bVar1;
 bVar1 = DAT_00002c62 >> 6;
 if ((DAT_00002c62 & 0x20) == 0) {
  bVar1 = 0;
 }
 if (bVar1 == 1) {
  DAT_00002c38._1_1_ = 2;
 }
 else {
  if (bVar1 != 2) {
   DAT_00002c38._1_1_ = 0;
   DAT_00002c3a = 200;
   goto LAB_fff12029;
  }
  DAT_00002c38._1_1_ = 1;
 }
 DAT_00002c3a = 100;
LAB_fff12029:
 DAT_00002c38._0_1_ = 5;
 if (param_1 != '\0') {
  DAT_00002c38._0_1_ = 1;
 }
 DAT_00003706 = 0;
 if ((param_1 == '\0') && (DAT_0000c32c == '\x02')) {
  DAT_00002c36 = DAT_00002c36 | 8;
 }
 return;
}

/* @@ 0xFFF1204E sub_FFF1204E | 24B | ghidra | callers(1): sub_FFF11F21 */
void sub_FFF1204E(void)
{
 DAT_00002c38 = 0x406;
 DAT_00002c3a = 200;
 DAT_00003706 = 0;
 return;
}

/* @@ 0xFFF12066 sub_FFF12066 | 41B | ghidra | callers(1): sub_FFF11F21 */
void sub_FFF12066(void)
{
 DAT_00002c38._1_1_ = 3;
 if (((DAT_00002c38._0_1_ == '\x05') || (DAT_00002c38._0_1_ == '\x01')) ||
  (DAT_00002c38._0_1_ == '\x03')) {
  DAT_00002c3a = 100;
 }
 else {
  DAT_00002c3a = 200;
 }
 DAT_00003706 = 0;
 DAT_00002c38._0_1_ = 3;
 return;
}

/* @@ 0xFFF1208F sub_FFF1208F | 182B | ghidra | callers(1): sub_FFF11D3E */
void sub_FFF1208F(void)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 char cVar4;
 int iVar5;
 undefined1 auStack_1c [20];
 undefined4 local_8;
 puVar1 = auStack_1c;
 for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if ((DAT_00002c62 & 0x10) != 0) {
  uVar2 = sub_FFF4F9AE();
  puVar1 = auStack_1c;
  puVar3 = auStack_1c;
  local_8._0_1_ = (char)(uVar2 >> 0x18);
  if (local_8._0_1_ != '\0') {
   DAT_00002c62 = DAT_00002c62 & 0xef;
   local_8 = uVar2;
   if (local_8._0_1_ == '\x01') {
    for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar1 = 0x20;
     puVar1 = puVar1 + 1;
    }
    sub_FFF5AE5E(auStack_1c,local_8 & 0xff);
   }
   else {
    if (local_8._0_1_ != '\x02') {
     return;
    }
    for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar3 = 0x20;
     puVar3 = puVar3 + 1;
    }
    sub_FFF4D361(auStack_1c,local_8 & 0xffff);
    if (local_8._1_1_ != '\0') {
     sub_FFF4E0DF((int)auStack_1c,0x12);
    }
   }
   cVar4 = sub_FFF2BE21();
   uVar2 = sub_FFF1B387((int)auStack_1c,0x12,cVar4);
   if (uVar2 != 0) {
    sub_FFF28039(&DAT_00002c4d,auStack_1c,uVar2);
    DAT_00002c61 = (char)uVar2 + '\x02';
   }
   if (DAT_00002c38._0_1_ == '\x05') {
    sub_FFF12323();
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
  }
 }
 return;
}

/* @@ 0xFFF12145 sub_FFF12145 | 20B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF12145(undefined4 *param_1,byte *param_2)
{
 *param_2 = DAT_00002c62 >> 6;
 *param_1 = &DAT_00002c3f;
 return;
}

/* @@ 0xFFF12159 sub_FFF12159 | 135B | ghidra | callers(1): sub_FFF11D3E */
void sub_FFF12159(void)
{
 uint uVar1;
 undefined1 *puVar2;
 char cVar3;
 int iVar4;
 char local_1c;
 char cStack_1b;
 undefined1 auStack_18 [20];
 if ((DAT_00002c86 & 0x80) != 0) {
  uVar1 = sub_FFF4FA7D();
  local_1c = (char)(uVar1 >> 0x18);
  if ((local_1c != '\0') && (DAT_00002c86 = DAT_00002c86 & 0x7f, local_1c == '\x02')) {
   puVar2 = auStack_18;
   for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   sub_FFF4D361(auStack_18,uVar1 & 0xffff);
   cStack_1b = (char)(uVar1 >> 0x10);
   if (cStack_1b != '\0') {
    sub_FFF4E0DF((int)auStack_18,0x12);
   }
   cVar3 = sub_FFF2BE21();
   uVar1 = sub_FFF1B387((int)auStack_18,0x12,cVar3);
   if (uVar1 != 0) {
    sub_FFF28039(&DAT_00002c71,auStack_18,uVar1);
    DAT_00002c85 = (char)uVar1 + '\x02';
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 return;
}

/* @@ 0xFFF121E0 sub_FFF121E0 | 164B | ghidra | callers(1): sub_FFF11D3E */
void sub_FFF121E0(void)
{
 uint uVar1;
 undefined1 *puVar2;
 char cVar3;
 int iVar4;
 char local_1c;
 undefined1 auStack_18 [20];
 if ((DAT_00002cbf & 0x40) != 0) {
  uVar1 = sub_FFF4FA86();
  local_1c = (char)(uVar1 >> 0x18);
  if (local_1c != '\0') {
   DAT_00002cbf = DAT_00002cbf & 0xbf;
   if (local_1c == '\x01') {
    puVar2 = auStack_18;
    for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar2 = 0x20;
     puVar2 = puVar2 + 1;
    }
    sub_FFF5AE5E(auStack_18,uVar1 & 0xff);
   }
   else {
    if (local_1c != '\x02') {
     return;
    }
    puVar2 = auStack_18;
    for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar2 = 0x20;
     puVar2 = puVar2 + 1;
    }
    sub_FFF4D361(auStack_18,uVar1 & 0xffff);
   }
   cVar3 = sub_FFF2BE21();
   uVar1 = sub_FFF1B387((int)auStack_18,0x12,cVar3);
   if (uVar1 != 0) {
    sub_FFF28039(&DAT_00002caa,auStack_18,uVar1);
    DAT_00002cbe = (char)uVar1 + '\x02';
   }
   if (DAT_00002c38._0_1_ == '\x02') {
    sub_FFF12323();
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
  }
 }
 return;
}

/* @@ 0xFFF12284 sub_FFF12284 | 7B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF12284(undefined4 *param_1)
{
 *param_1 = &DAT_00002c9c;
 return;
}

/* @@ 0xFFF1228B sub_FFF1228B | 7B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF1228B(undefined4 *param_1)
{
 *param_1 = &DAT_00002c63;
 return;
}

