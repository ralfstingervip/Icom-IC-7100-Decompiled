// Function: sub_8041746 @ 0x08041746
__int64 __fastcall sub_8041746(int a1, int a2, _BYTE *a3, int a4, int a5)
{
  int v9; // r7
  int v10; // r0
  bool v12[40]; // [sp+0h] [bp-28h] BYREF

  sub_80404A6(byte_20001F04, 0, v12);
  byte_20001F78 = *a3 + 1;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -93;
  byte_20001F0D = 1;
  v9 = a1 + 25 * a4;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v9 + 11) + 20 * *(unsigned __int8 *)(v9 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v9 + 11)
                                                 + 5 * *(unsigned __int8 *)(v9 + 10)
                                                 + 2 * a5
                                                 + 2));
    v10 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v9 + 11)
          + 5 * *(unsigned __int8 *)(v9 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v9 + 11) + 7 + 32 * *(unsigned __int8 *)(v9 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v9 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v9 + 10)
                                                                                  + 8 * a5]);
    v10 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v9 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v9 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v9 + 11) + 12 * *(unsigned __int8 *)(v9 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v9 + 11)
                                                 + 3 * *(unsigned __int8 *)(v9 + 10)
                                                 + a5
                                                 + 1));
    v10 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v9 + 11) + 3 * *(unsigned __int8 *)(v9 + 10) + a5 + 1);
  }
  dword_20001F08 = v10;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  return *(_QWORD *)v12;
}

