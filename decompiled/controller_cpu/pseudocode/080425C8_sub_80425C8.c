// Function: sub_80425C8 @ 0x080425C8
void __fastcall sub_80425C8(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char *v13; // r9
  bool v14; // [sp+8h] [bp-30h] BYREF
  int v15; // [sp+10h] [bp-28h]

  v15 = a4;
  sub_80404A6(byte_20001F04, 0, &v14);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v15;
  v11 = a1 + 25 * (unsigned __int8)v15;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v15, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v13 = (char *)&dword_20001044 + 78 * v10;
  dword_20001F08 = (int)(v13 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a3 + 35;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 126;
  byte_20001F0D = 0;
  byte_20001F0C = 16;
  dword_20001F08 = (int)(v13 + 277);
  sub_803E4F4(4, (unsigned __int8)v15, (unsigned __int8 *)byte_20001F04, 0x7Eu, a6, a7);
  JUMPOUT(0x8042054);
}

