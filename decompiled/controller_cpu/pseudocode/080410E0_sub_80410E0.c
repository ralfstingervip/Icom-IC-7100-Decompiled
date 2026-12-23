// Function: sub_80410E0 @ 0x080410E0
void __fastcall sub_80410E0(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r7
  int v11; // r2
  int v12; // r3
  unsigned __int8 *v13; // r2
  int v14; // r0
  int v15; // r1
  _BYTE *v16; // r2
  int v17; // r0
  int v18; // r1
  _BYTE *v19; // r2
  int v20; // r0
  int v21; // r1
  _BYTE *v22; // r2
  char v23; // r0
  bool v24; // [sp+8h] [bp-30h] BYREF
  int v25; // [sp+10h] [bp-28h]

  v25 = a4;
  sub_80404A6(byte_20001F04, 0, &v24);
  byte_20001F78 = *a3 + 4;
  byte_20001F79 = a3[1] + 5;
  byte_20001F7A = 0;
  byte_20001F7B = 0;
  v10 = a1 + 25 * (unsigned __int8)v25;
  v11 = *(unsigned __int8 *)(v10 + 10) + (*(unsigned __int8 *)(v10 + 11) << 8);
  if ( a2 == 1 )
  {
    v12 = 5 * v11;
    v13 = (unsigned __int8 *)*((_DWORD *)&unk_805B75C + 5 * v11 + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    v12 = (int)byte_80559A4;
    v13 = *(unsigned __int8 **)&byte_80559A4[32 * v11 + 16 + 8 * a5];
  }
  else
  {
    v12 = 3 * v11;
    v13 = (unsigned __int8 *)*((_DWORD *)&unk_8065844 + 3 * v11 + a5 + 1);
  }
  dword_20001F7C = (int)&unk_804D758 + 8 * *v13 - 8;
  sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, v12);
  sub_8040B4C((int)&unk_20001D10, 128, 0x20u);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    v14 = (unsigned __int8)((unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                         + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                         + 5 * *(unsigned __int8 *)(v10 + 10)
                                                         + 2 * a5
                                                         + 2))
                          - 1);
    v15 = 0;
    if ( v14 >= 1 )
    {
      v16 = &unk_20001D10;
      do
      {
        *v16++ = *(_BYTE *)(v15
                          + *((_DWORD *)&unk_805B75C
                            + 1280 * *(unsigned __int8 *)(v10 + 11)
                            + 5 * *(unsigned __int8 *)(v10 + 10)
                            + 2 * a5
                            + 2)
                          + 1);
        ++v15;
      }
      while ( v15 < v14 );
    }
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    v17 = (unsigned __int8)((unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                          * *(unsigned __int8 *)(v10 + 11)
                                                                                          + 16
                                                                                          + 32
                                                                                          * *(unsigned __int8 *)(v10 + 10)
                                                                                          + 8 * a5])
                          - 1);
    v18 = 0;
    if ( v17 >= 1 )
    {
      v19 = &unk_20001D10;
      do
      {
        *v19++ = *(_BYTE *)(v18
                          + *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                                   + 16
                                                   + 32 * *(unsigned __int8 *)(v10 + 10)
                                                   + 8 * a5]
                          + 1);
        ++v18;
      }
      while ( v18 < v17 );
    }
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    v20 = (unsigned __int8)((unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                         + 768 * *(unsigned __int8 *)(v10 + 11)
                                                         + 3 * *(unsigned __int8 *)(v10 + 10)
                                                         + a5
                                                         + 1))
                          - 1);
    v21 = 0;
    if ( v20 >= 1 )
    {
      v22 = &unk_20001D10;
      do
      {
        *v22++ = *(_BYTE *)(v21
                          + *((_DWORD *)&unk_8065844
                            + 768 * *(unsigned __int8 *)(v10 + 11)
                            + 3 * *(unsigned __int8 *)(v10 + 10)
                            + a5
                            + 1)
                          + 1);
        ++v21;
      }
      while ( v21 < v20 );
    }
  }
  byte_20001F78 = *a3 + 25;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  sub_802FD28((int)&unk_20001D10, 128);
  byte_20001F0C = v23;
  dword_20001F08 = (int)&unk_20001D10;
  sub_803E4F4(0, (unsigned __int8)v25, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  JUMPOUT(0x8042054);
}

