// Function: sub_8043CC4 @ 0x08043CC4
void __fastcall sub_8043CC4(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  unsigned __int8 *v11; // r4
  int v12; // r0
  int v13; // r9
  unsigned __int8 v14; // r0
  int v15; // r1
  unsigned __int8 v16; // r0
  unsigned __int8 v17; // r1
  bool v18; // zf
  bool v19; // [sp+8h] [bp-30h] BYREF
  int v20; // [sp+10h] [bp-28h]

  v20 = a4;
  sub_80404A6(byte_20001F04, 0, &v19);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = 126;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v20;
  v11 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v20);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_805B75C + 5120 * v11[11] + 20 * v11[10] + 2) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * v11[11]
                                                 + 5 * v11[10]
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C + 1280 * v11[11] + 5 * v11[10] + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7 && byte_80559A4[0x2000 * v11[11] + 7 + 32 * v11[10]] )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v11[11]
                                                                                  + 16
                                                                                  + 32 * v11[10]
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * v11[11] + 16 + 32 * v11[10] + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_8065844 + 3072 * v11[11] + 12 * v11[10] + 1) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * v11[11]
                                                 + 3 * v11[10]
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * v11[11] + 3 * v11[10] + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v20, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 10;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 126;
  byte_20001F7B = 12;
  v13 = sub_802FBA8(v11 + 12);
  byte_20001F0D = 2;
  if ( byte_20001F04[0] == 3 )
  {
    v14 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v13 + 4));
    v15 = *(_DWORD *)(v13 + 4);
  }
  else
  {
    if ( *(_BYTE *)v13 )
      byte_20001F04[0] = 6;
    v14 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v13 + 8));
    v15 = *(_DWORD *)(v13 + 8);
  }
  byte_20001F0C = v14;
  dword_20001F08 = v15;
  sub_803E4F4(4, (unsigned __int8)v20, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  v16 = *a3 - 117;
  byte_20001F78 = v16;
  v17 = a3[1] + 5;
  byte_20001F79 = v17;
  byte_20001F7A = 21;
  byte_20001F7B = 19;
  v18 = (unsigned __int8)byte_200010D9 == v10 + 1;
  if ( (unsigned __int8)byte_200010D9 != v10 + 1 )
    v18 = (unsigned __int8)byte_200010D8 == v10 + 1;
  if ( v18 )
  {
    sub_802FBE8(v16, v17, 21, 19, 1);
    sub_802F358((unsigned __int8)(*a3 - 115), (unsigned __int8)(a3[1] + 7), (char *)v11 + 12, 1, 1);
  }
  else
  {
    sub_802F358((unsigned __int8)(*a3 - 115), (unsigned __int8)(a3[1] + 7), (char *)v11 + 12, 1, 0);
  }
  JUMPOUT(0x8042058);
}

