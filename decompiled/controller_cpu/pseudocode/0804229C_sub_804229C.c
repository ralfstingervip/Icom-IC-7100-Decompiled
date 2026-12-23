// Function: sub_804229C @ 0x0804229C
void __fastcall sub_804229C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-30h] BYREF
  int v13; // [sp+10h] [bp-28h]

  v13 = a4;
  sub_80404A6(byte_20001F04, 0, &v12);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = a1 + 25 * (unsigned __int8)v13;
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
  sub_803E4F4(0, (unsigned __int8)v13, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = -112;
  byte_20001F0D = 0;
  JUMPOUT(0x804202A);
}

