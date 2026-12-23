// Function: sub_8043F1C @ 0x08043F1C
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

