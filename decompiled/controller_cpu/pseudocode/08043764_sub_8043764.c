// Function: sub_8043764 @ 0x08043764
unsigned int __fastcall sub_8043764(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r8
  char v9; // r0
  int v10; // r1
  char v11; // r0
  char v12; // r0
  char v13; // r0
  char v14; // r0
  char v15; // r0
  char v16; // r0

  v8 = (char *)&dword_20001044 + 78 * a3;
  v9 = *a2 + 5;
  v10 = (unsigned __int8)v8[274];
  byte_20001F78 = v9;
  byte_20001F79 = a2[1] + 2;
  if ( v10 )
  {
    byte_20001F7A = -100;
    byte_20001F7B = 12;
    sub_802FD28((int)(v8 + 275), 19);
    byte_20001F0C = v13;
    dword_20001F08 = (int)(v8 + 275);
    byte_20001F0D = 0;
    byte_20001F04[0] = 7;
    sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
    sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  }
  else
  {
    byte_20001F7A = 63;
    byte_20001F7B = 12;
    sub_802FD28((int)(v8 + 275), 10);
    byte_20001F0C = v11;
    dword_20001F08 = (int)(v8 + 275);
    byte_20001F0D = 0;
    byte_20001F04[0] = 7;
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
    byte_20001F78 = *a2 + 76;
    byte_20001F79 = a2[1] + 2;
    byte_20001F7A = 48;
    byte_20001F7B = 12;
    sub_802FD28((int)(v8 + 285), 8);
    byte_20001F0C = v12;
    dword_20001F08 = (int)(v8 + 285);
    byte_20001F0D = 2;
    byte_20001F04[0] = 7;
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  }
  byte_20001F78 = *a2 + 12;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 56;
  byte_20001F7B = 10;
  sub_802FD28((int)(v8 + 294), 10);
  byte_20001F0C = v14;
  dword_20001F08 = (int)(v8 + 294);
  byte_20001F0D = 2;
  byte_20001F04[0] = 2;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 76;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 36;
  byte_20001F7B = 10;
  sub_802FD28((int)(v8 + 304), 6);
  byte_20001F0C = v15;
  dword_20001F08 = (int)(v8 + 304);
  byte_20001F0D = 0;
  byte_20001F04[0] = 2;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 121;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 40;
  byte_20001F7B = 10;
  sub_802FD28((int)(v8 + 310), 8);
  byte_20001F0C = v16;
  dword_20001F08 = (int)(v8 + 310);
  byte_20001F0D = 2;
  byte_20001F04[0] = 2;
  return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}

