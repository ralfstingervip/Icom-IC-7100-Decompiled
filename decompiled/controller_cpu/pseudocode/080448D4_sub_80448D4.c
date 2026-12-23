// Function: sub_80448D4 @ 0x080448D4
void __fastcall sub_80448D4(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r10
  unsigned __int8 *v10; // r7
  int v11; // r0
  char *v12; // r8
  int v13; // r0
  int v14; // r10
  int v15; // r0
  int v16; // r7
  int v17; // r7
  char v18; // r0
  char v19; // r0
  char v20; // r1
  char v21; // r0
  char v22; // r0
  int v23; // r0
  char v24; // r0
  char *v25; // r7
  char v26; // r0
  char v27; // r0
  bool v28; // [sp+8h] [bp-30h] BYREF
  int v29; // [sp+Ch] [bp-2Ch]
  _BYTE *v30; // [sp+10h] [bp-28h]

  v29 = a2;
  v30 = a3;
  sub_80404A6(byte_20001F04, 0, &v28);
  byte_20001F78 = *v30 + 5;
  byte_20001F79 = v30[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v9 = 25 * a4;
  v10 = (unsigned __int8 *)(a1 + 25 * a4);
  if ( (unsigned __int8)v29 == 1 )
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
  else if ( (unsigned __int8)v29 == 2 )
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
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *v30 + 17;
  byte_20001F79 = v30[1] + 15;
  byte_20001F7A = -112;
  switch ( v10[12] )
  {
    case 0u:
      sub_80404A6(byte_20001F04, 0, &v28);
      if ( byte_20001F04[0] == 7 )
        byte_20001F04[0] = 6;
      byte_20001F0D = 2;
      goto LABEL_28;
    case 1u:
      sub_80404A6(0, byte_20001F04, 0);
      byte_20001F0D = 2;
      goto LABEL_28;
    case 2u:
      v12 = (char *)&dword_20001044 + v9;
      sub_802FD28((int)&dword_20001044 + v9 + 71, 2);
      v14 = sub_802FD88(7, (int)&dword_20001044 + v9 + 71, v13, 0, 0);
      sub_802FD28((int)(v12 + 52), 19);
      v16 = v15;
      sub_80404A6(0, byte_20001F04, 0);
      v17 = sub_802FD88((unsigned __int8)byte_20001F04[0], (int)(v12 + 52), v16, 0, 0);
      if ( v17 + v14 + 2 < 145 )
      {
        byte_20001F78 = *v30 + 17;
        byte_20001F7A = -114 - v17;
        byte_20001F04[0] = 7;
        byte_20001F0D = 2;
        sub_802FD28((int)(v12 + 71), 2);
        byte_20001F0C = v21;
        dword_20001F08 = (int)(v12 + 71);
        sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
        sub_80404A6(0, byte_20001F04, 0);
        v19 = *v30 - 95 - v17;
        v20 = 2;
      }
      else
      {
        byte_20001F7A = 12;
        byte_20001F04[0] = 7;
        byte_20001F0D = 0;
        sub_802FD28((int)(v12 + 71), 2);
        byte_20001F0C = v18;
        dword_20001F08 = (int)(v12 + 71);
        sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
        sub_80404A6(0, byte_20001F04, 0);
        v19 = *v30 + 31;
        LOBYTE(v17) = -126;
        v20 = 0;
      }
      byte_20001F7A = v17;
      byte_20001F78 = v19;
      byte_20001F0D = v20;
      sub_802FD28((int)(v12 + 52), 19);
      byte_20001F0C = v22;
      v23 = (int)(v12 + 52);
      goto LABEL_30;
    case 3u:
      byte_20001F0D = 2;
      byte_20001F04[0] = 7;
      sub_802FD28((int)&dword_20001044 + v9 + 52, 19);
      byte_20001F0C = v24;
      dword_20001F08 = (int)&dword_20001044 + v9 + 52;
      sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
      break;
    case 4u:
      byte_20001F78 = *v30 + 17;
      byte_20001F7A = 12;
      byte_20001F04[0] = 7;
      byte_20001F0D = 0;
      v25 = (char *)&dword_20001044 + v9;
      sub_802FD28((int)&dword_20001044 + v9 + 71, 2);
      byte_20001F0C = v26;
      dword_20001F08 = (int)&dword_20001044 + v9 + 71;
      sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
      sub_80404A6(0, byte_20001F04, 0);
      byte_20001F78 = *v30 + 31;
      byte_20001F7A = 126;
      byte_20001F0D = 0;
      goto LABEL_29;
    case 5u:
      sub_80404A6(byte_20001F04, 0, &v28);
      if ( byte_20001F04[0] == 7 )
        byte_20001F04[0] = 6;
LABEL_28:
      v25 = (char *)&dword_20001044 + v9;
LABEL_29:
      sub_802FD28((int)(v25 + 52), 19);
      byte_20001F0C = v27;
      v23 = (int)(v25 + 52);
LABEL_30:
      dword_20001F08 = v23;
      sub_803E4F4(4, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
      sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
      break;
    default:
      break;
  }
  JUMPOUT(0x8042058);
}

