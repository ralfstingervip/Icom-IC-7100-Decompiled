// Function: sub_8044CA8 @ 0x08044CA8
void __fastcall sub_8044CA8(int a1, int a2, _BYTE *a3, int a4, _BYTE *a5, char *a6)
{
  char *v7; // r9
  char v8; // r0

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F0D = 0;
  v7 = (char *)&dword_20001044 + 25 * a4;
  sub_802FD28((int)(v7 + 51), 20);
  byte_20001F0C = v8;
  dword_20001F08 = (int)(v7 + 51);
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
}

