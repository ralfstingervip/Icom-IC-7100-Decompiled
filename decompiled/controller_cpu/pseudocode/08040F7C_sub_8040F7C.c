// Function: sub_8040F7C @ 0x08040F7C
void __fastcall sub_8040F7C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-28h] BYREF

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 0;
  sub_80404A6(byte_20001F04, 0, &v12);
  v10 = a1 + 25 * a4;
  if ( a2 == 3 )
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
  dword_20001F08 = v11;
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  JUMPOUT(0x80421CA);
}

