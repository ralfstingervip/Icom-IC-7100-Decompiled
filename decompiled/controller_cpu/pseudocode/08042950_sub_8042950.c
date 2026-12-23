// Function: sub_8042950 @ 0x08042950
void __fastcall sub_8042950(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  unsigned __int8 *v10; // r6
  int v11; // r0
  _BYTE *v12; // r0
  unsigned __int8 *v13; // r1
  int v14; // r2
  _BYTE *v15; // r0
  int v16; // r1
  bool v17; // [sp+8h] [bp-30h] BYREF
  int v18; // [sp+10h] [bp-28h]

  v18 = a4;
  sub_80404A6(byte_20001F04, 0, &v17);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v18);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_805B75C + 5120 * v10[11] + 20 * v10[10] + 2) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * v10[11]
                                                 + 5 * v10[10]
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C + 1280 * v10[11] + 5 * v10[10] + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7 && byte_80559A4[0x2000 * v10[11] + 7 + 32 * v10[10]] )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v10[11]
                                                                                  + 16
                                                                                  + 32 * v10[10]
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * v10[11] + 16 + 32 * v10[10] + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_8065844 + 3072 * v10[11] + 12 * v10[10] + 1) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * v10[11]
                                                 + 3 * v10[10]
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * v10[11] + 3 * v10[10] + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v18, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_803310C((int)&unk_20001F80, 3);
  v12 = &unk_20001F80;
  v13 = v10;
  v14 = 3;
  do
  {
    *v12++ = v13[12];
    ++v13;
    --v14;
  }
  while ( v14 );
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 24;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  byte_20001F0C = 3;
  dword_20001F08 = (int)&unk_20001F80;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_803310C((int)&unk_20001F3C, 8);
  v15 = &unk_20001F3C;
  v16 = 8;
  do
  {
    *v15++ = v10[15];
    ++v10;
    --v16;
  }
  while ( v16 );
  byte_20001F78 = *a3 + 41;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 120;
  byte_20001F0D = 0;
  byte_20001F0C = 8;
  dword_20001F08 = (int)&unk_20001F3C;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}

