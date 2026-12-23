// Function: sub_8043B1C @ 0x08043B1C
void __fastcall sub_8043B1C(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  int v7; // r10
  char *v8; // r8
  char v9; // r0
  char *v10; // r8
  int v11; // r0
  int v12; // r7
  unsigned __int8 v13; // r0
  int v14; // r1
  char v15; // r0
  char v16; // r0
  unsigned __int8 v17; // r0
  unsigned __int8 v18; // r1
  bool v19; // zf
  bool v20; // [sp+8h] [bp-30h] BYREF
  int v21; // [sp+10h] [bp-28h]

  v21 = a3;
  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 12;
  byte_20001F7B = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  v7 = (unsigned __int8)a3;
  v8 = (char *)&dword_20001044 + 78 * (unsigned __int8)a3;
  sub_802FD28((int)(v8 + 274), 2);
  byte_20001F0C = v9;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_80404A6(byte_20001F04, 0, &v20);
  v10 = v8 + 276;
  v11 = sub_802FBA8(v10);
  v12 = v11;
  byte_20001F78 = *a2 + 19;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 114;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  if ( byte_20001F04[0] == 3 )
  {
    v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v11 + 4));
    v14 = *(_DWORD *)(v12 + 4);
  }
  else
  {
    if ( *(_BYTE *)v11 )
      byte_20001F04[0] = 6;
    v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v11 + 8));
    v14 = *(_DWORD *)(v12 + 8);
  }
  byte_20001F0C = v13;
  dword_20001F08 = v14;
  sub_803E4F4(0, (unsigned __int8)v21, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  byte_20001F78 = *a2 + 112;
  byte_20001F79 = a2[1] + 15;
  byte_20001F7A = 24;
  byte_20001F7B = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  sub_802FD28((int)"[  ]", 5);
  byte_20001F0C = v15;
  dword_20001F08 = (int)"[  ]";
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 118;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 12;
  byte_20001F7B = 7;
  byte_20001F04[0] = 1;
  byte_20001F0D = 1;
  sub_802FD28((int)v10, 2);
  byte_20001F0C = v16;
  dword_20001F08 = (int)v10;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v17 = *a2 - 117;
  byte_20001F78 = v17;
  v18 = a2[1] + 5;
  byte_20001F79 = v18;
  byte_20001F7A = 21;
  byte_20001F7B = 19;
  v19 = (unsigned __int8)byte_200010D9 == v7 + 1;
  if ( (unsigned __int8)byte_200010D9 != v7 + 1 )
    v19 = (unsigned __int8)byte_200010D8 == v7 + 1;
  if ( v19 )
  {
    sub_802FBE8(v17, v18, 21, 19, 1);
    sub_802F358((unsigned __int8)(*a2 - 115), (unsigned __int8)(a2[1] + 7), v10, 0, 1);
  }
  else
  {
    sub_802F358((unsigned __int8)(*a2 - 115), (unsigned __int8)(a2[1] + 7), v10, 0, 0);
  }
  JUMPOUT(0x8042058);
}

