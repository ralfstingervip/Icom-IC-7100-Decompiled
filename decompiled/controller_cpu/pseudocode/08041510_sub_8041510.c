// Function: sub_8041510 @ 0x08041510
void __fastcall sub_8041510(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char *v13; // r10
  __int64 v14; // r2
  int v15; // r0
  char v16; // r8
  char v17; // r5
  char v18; // r0
  char v19; // r0
  bool v20[8]; // [sp+8h] [bp-30h] BYREF
  int v21; // [sp+10h] [bp-28h]

  v21 = a4;
  sub_80404A6(byte_20001F04, 0, v20);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v21;
  v11 = a1 + 25 * (unsigned __int8)v21;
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
  sub_803E4F4(0, (unsigned __int8)v21, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_8040B4C((int)&unk_20001F44, 5, 0x20u);
  sub_80404A6(&byte_20001FAF, 0, v20);
  v13 = (char *)&dword_20001044 + 78 * v10;
  LODWORD(v14) = &unk_20001F44;
  sub_802E2C4((unsigned __int8)byte_20001FAF, (unsigned __int8)v13[284], v14);
  sub_802FD28((int)&unk_20001F44, 5);
  v16 = sub_802FD88((unsigned __int8)byte_20001FAF, (int)&unk_20001F44, v15, 0, 0);
  v13 += 274;
  v17 = sub_802FD88(3, (int)v13, 10, 0, 0);
  byte_20001F78 = *a3 - 95 - v17 - v16;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = v17;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  sub_802FD28((int)v13, 10);
  byte_20001F0C = v18;
  dword_20001F08 = (int)v13;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 += v17;
  byte_20001F7A = v16;
  byte_20001F04[0] = byte_20001FAF;
  byte_20001F0D = 2;
  sub_802FD28((int)&unk_20001F44, 5);
  byte_20001F0C = v19;
  dword_20001F08 = (int)&unk_20001F44;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}

