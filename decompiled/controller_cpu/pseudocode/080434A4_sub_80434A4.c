// Function: sub_80434A4 @ 0x080434A4
void __fastcall sub_80434A4(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r8
  int v10; // r4
  int v11; // r0
  char *v12; // r0
  int v13; // r1
  char v14; // r1
  int v15; // r9
  char v16; // r0
  bool v17; // [sp+8h] [bp-30h] BYREF
  _BYTE *v18; // [sp+Ch] [bp-2Ch]
  int v19; // [sp+10h] [bp-28h]

  v18 = a3;
  v19 = a4;
  sub_80404A6(byte_20001F04, 0, &v17);
  byte_20001F78 = *v18 + 5;
  byte_20001F79 = v18[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v9 = (unsigned __int8)v19;
  v10 = a1 + 25 * (unsigned __int8)v19;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v19, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  v12 = (char *)&dword_20001044 + 78 * v9;
  v13 = (unsigned __int8)v12[274];
  if ( v13 == 1 )
  {
    v14 = 3;
  }
  else if ( v13 == 2 )
  {
    v14 = 6;
  }
  else
  {
    v14 = 7;
  }
  byte_20001F04[0] = v14;
  byte_20001F78 = *v18 + 5;
  byte_20001F79 = v18[1] + 15;
  byte_20001F7A = -100;
  byte_20001F0D = 2;
  v15 = (int)(v12 + 275);
  sub_802FD28((int)(v12 + 275), 70);
  byte_20001F0C = v16;
  dword_20001F08 = v15;
  sub_803E4F4(4, (unsigned __int8)v19, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  JUMPOUT(0x8042054);
}

