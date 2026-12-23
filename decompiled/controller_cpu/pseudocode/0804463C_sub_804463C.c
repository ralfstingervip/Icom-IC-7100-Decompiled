// Function: sub_804463C @ 0x0804463C
void __fastcall sub_804463C(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  char *v8; // r10
  char v9; // r0
  char v10; // r0
  char v11; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 18;
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  v8 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v8 + 274), 3);
  byte_20001F0C = v9;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F0D = 0;
  byte_20001F0E = 0;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 102;
  dword_20001F08 = (int)(v8 + 277);
  sub_802FD28((int)(v8 + 277), 16);
  byte_20001F0C = v10;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  byte_20001F78 = *a2 - 120;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 24;
  byte_20001F0D = 2;
  byte_20001F04[0] = 7;
  sub_802FD28((int)(v8 + 293), 4);
  byte_20001F0C = v11;
  dword_20001F08 = (int)(v8 + 293);
  JUMPOUT(0x80438F0);
}

